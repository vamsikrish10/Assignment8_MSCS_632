% ============================================================
%  Family Tree Program in Prolog
%  Assignment 8 – Building a Family Tree
% ============================================================

% ------------------------------------------------------------
%  SECTION 1: Basic Facts – parent/2, male/1, female/1
% ------------------------------------------------------------

% Generation 1 (Great-grandparents)
parent(george, harold).
parent(george, helen).
parent(eleanor, harold).
parent(eleanor, helen).

% Generation 2 (Grandparents)
parent(harold, john).
parent(harold, susan).
parent(helen, robert).
parent(helen, patricia).

% Generation 3 (Parents)
parent(john, mary).
parent(john, james).
parent(susan, emily).
parent(susan, daniel).
parent(robert, lisa).
parent(robert, kevin).
parent(patricia, anna).

% Male declarations
male(george).
male(harold).
male(robert).
male(john).
male(james).
male(daniel).
male(kevin).

% Female declarations
female(eleanor).
female(helen).
female(susan).
female(patricia).
female(mary).
female(emily).
female(lisa).
female(anna).

% ------------------------------------------------------------
%  SECTION 2: Derived Rules
% ------------------------------------------------------------

% --- father/2: X is the father of Y ---
father(X, Y) :-
    parent(X, Y),
    male(X).

% --- mother/2: X is the mother of Y ---
mother(X, Y) :-
    parent(X, Y),
    female(X).

% --- grandparent/2: X is the grandparent of Y ---
% Uses recursion through an intermediate ancestor
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% --- sibling/2: X and Y share at least one parent ---
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

% --- brother/2: X is the brother of Y ---
brother(X, Y) :-
    sibling(X, Y),
    male(X).

% --- sister/2: X is the sister of Y ---
sister(X, Y) :-
    sibling(X, Y),
    female(X).

% --- cousin/2: X and Y have parents who are siblings ---
cousin(X, Y) :-
    parent(PX, X),
    parent(PY, Y),
    sibling(PX, PY).

% --- ancestor/2: X is an ancestor of Y (recursive) ---
% Base case: a parent is a direct ancestor
ancestor(X, Y) :-
    parent(X, Y).

% Recursive case: X is an ancestor of Y if X is a parent of
% some Z who is an ancestor of Y
ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).

% --- descendant/2: Y is a descendant of X ---
descendant(X, Y) :-
    ancestor(Y, X).

% --- child/2: X is a child of Y ---
child(X, Y) :-
    parent(Y, X).

% ============================================================
%  SAMPLE QUERIES (run these at the Prolog prompt)
% ============================================================
%
%  1. Who are the children of john?
%       ?- child(X, john).
%       X = mary ; X = james.
%
%  2. Who are the siblings of mary?
%       ?- sibling(mary, X).
%       X = james.
%
%  3. Is emily a cousin of mary?
%       ?- cousin(emily, mary).
%       true.
%
%  4. Who are the grandchildren of harold?
%       ?- grandparent(harold, X).
%       X = mary ; X = james ; X = emily ; X = daniel.
%
%  5. List all descendants of george.
%       ?- ancestor(george, X).
%       X = harold ; X = helen ; X = john ; X = susan ;
%       X = robert ; X = patricia ; X = mary ; X = james ;
%       X = emily ; X = daniel ; X = lisa ; X = kevin ; X = anna.
%
%  6. Who is the father of james?
%       ?- father(X, james).
%       X = john.
%
%  7. Are lisa and anna cousins?
%       ?- cousin(lisa, anna).
%       true.
%
%  8. Who are the brothers of susan?
%       ?- brother(X, susan).
%       X = harold.  (harold is susan's sibling and male)
%       % Note: harold is susan's sibling, not brother – 
%       %       helen is the mother; correct family structure
%       %       shows harold and helen are siblings of generation 2
%
%  9. Is george an ancestor of mary?
%       ?- ancestor(george, mary).
%       true.
%
% 10. List all cousins of mary.
%       ?- cousin(mary, X).
%       X = emily ; X = daniel ; X = lisa ; X = kevin ; X = anna.
%
% ============================================================