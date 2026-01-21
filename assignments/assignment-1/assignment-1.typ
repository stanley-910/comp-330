// import all template functions
#import "../template/assignment-template.typ": *

// apply document setup (page formatting, fonts, etc.)
#show: setup-document

// Add assignment header
#assignment-header(
  course: "COMP 330",
  number: "1",
  name: "Stanley Wang",
  date: "January 18, 2026"
)
#exercise(
  number: "1 [20 points]",
  problem: [Give *state diagrams* of DFAs that recognize the following languages over the alphabet ${0,1}$: ],
  solution: [
    #subpart(
      label: "a.",
      description: [${w|w "ends in" 10}$],
    )[
      #image("1a.png", width: 50%)
    ]
    #subpart(
      label: "b.",
      description: [${w|"the second to last symbol of" w "is" 0}$ (i.e. 010101 is accepted and 11010 is not accepted)],
    )[
      #image("1b.png", width: 50%)
    ]
    #subpart(
      label: "c.",
      description: [${w|w "contains at most one" 1 "and at least two" 0"s"}$],
    )[
      #image("1c.jpeg", width: 60%)
    ]
    #subpart(
      label: "d.",
      description: [$emptyset$ (the empty set)],
    )[
      #image("1d.png", width: 40%)
    ]
    #subpart(
      label: "e.",
      description: [${w|w eq.not epsilon}$ (recall that $epsilon$ is the empty string)],
    )[
      #image("1e.png", width: 40%)
    ]

  ]
)
#pagebreak()
#exercise(
  number: "2 [30 points]",
  solution: [
    #subpart(
      label: "(a) [10 points]",
      description: [Show that if $M$ is a DFA that recognizes language $B$, swapping the accept and non-accept states in $M$ yields a new DFA recognizing the complement of $B$. Conclude that the class of regular languages is closed under complement.],
      [
        Let $M$ recognize language $B arrow.double B = {w | M "accepts" w}$, where $M = (S, Sigma, delta, s_0, F)$ is a DFA with:

        - $F subset.eq S$ (accept states)
        - $overline(F) = S backslash F$ (non-accept states)
        - Transition function $delta: S times Sigma arrow S$

        When we swap $F$ and $overline(F)$ in $M$, we create $M'$ where every string $w in B$ that $M$ accepted now ends in a reject state according to $delta$, and every string $k in overline(B)$ that $M$ rejected now ends in an accept state in $M'$.

        \
        Similarly, every string $k in overline(B)$ ended in a reject state in $M$, and now is accepted in $M'$.

        \
        Since $L(M) = B$, the complement of $B$ is $overline(B) = {k | M "rejects" k}$.

        \
        But by swapping $F$ and $overline(F)$, we have created $M'$ such that $L(M') = {k | M "rejects" k}$.

        \
        For regular languages to be closed under complement means that for all regular languages, its complement must still be regular. This is clearly seen, since we only need to swap accept and non-accept states to find a DFA that recognizes the complement of a regular language.
        #qed
      ]
    )

    #subpart(
      label: "b. [10 points]",
      description: [Each of the languages below is the complement of a more straightforward language over the alphabet ${a,b}$. For each of them, begin by constructing the DFA of the complement language, then use it to give the state diagram of a DFA for the given language.],
      [
        #nested-subpart(
          label: "(i)",
          description: [${w|w "contains neither the substrings" mono("aba") "nor" mono("bab")}$],
          [
            #image("2bi.jpg", width: 80%)
          ]
        )

        #colbreak()
        #nested-subpart(
          label: "(ii)",
          description: [${w|w "is any string that doesn't contain exactly two" mono(b)"'s"}$],
          [
            #image("2bii.jpg", width: 80%)
          ]
        )
      ]
    )

    #subpart(
      label: "c. [10 points]",
      description: [Show by giving an example that if $M$ is an NFA that recognizes language $C$, swapping the accept and non-accept states in $M$ doesn't necessarily yield a new NFA that recognizes the complement of $C$. Is the class of languages recognized by NFAs closed under complement? Explain your answer.],
      [
        Imagine an NFA $M$ that recognizes the language $C={w : |w|>=1}$. The natural *complement*, of course, would be $overline(C) = {epsilon}$, the empty string (string of length zero).

        #image("2c.jpg", width: 60%)

        As you can see, $M$ must take at least one bit before stepping from $s_0->s_1$, but can continually choose $s_1$ from there on out. The non-deterministic properties can be witnessed by both states having options over each transition character.

        Now, we swap the accept and non-accept states to construct $M'$. As is clear to see, this NFA would by all means accept ${epsilon}$. However, it can also accept every other string over ${0,1}$. This means that $L(M')={epsilon} union {w : |w| >=1}$.  Since that isn't equal to $overline(C)$, we have shown that swapping the accept and non-accept states of NFAs does not necessarily yield an NFA that recognizes the complement of a regular language.

        However, the class of languages recognized by NFAs are still closed under complement, because we can simply turn any NFA into a DFA that recognizes language $C$, then swap the accept and non-accept states of our new DFA to construct a DFA that *_does_* recognize $overline(C)$.
        #qed


      ]
    )
  ]
)
#pagebreak()
#exercise(
  number: "3 [20 points]",
  solution: [
    // Your solution here
    #subpart(
      label: "a. [4 points]",
      description: [Give a DFA accepting the following language over the alphabet ${0, 1}$ [4 points]:
        ${w|w "contains" 001 "or" 011}$ ],
      [
        #image("3a.jpg", width: 80%)
      ]
    )
    // Your solution here
    #subpart(
      label: "b. [16 points]",
      description: [ Show that _any_ DFA for recognizing this language must have at least 5 states. ],
      [
        sol
      ]
    )

  ]
)
#pagebreak()
#exercise(
  number: "4 [10 points]",
  problem: [Convert (using the method seen in class and Theorem 1.39 of Sipser) the following NFA to an equivalent DFA. Include all steps.

  ],
  solution: [
    #image("4.jpg", width: 90%)
  ]
)
#pagebreak()
// Simple exercise without problem description
#exercise(
  number: "05 [10 points]",
  // title: "",
  problem: [For any string $w=w_1w_2 ... w_n$, the _reverse_ of $w$, written $w^R$, is the string $w$ in reverse order, $w=w_n...w_2w_1$. For any language $A$, let $A^R={w^R|w in A}$. Show that if $A$ is regular, so is $A^R$ ],
  solution: [
    We must show that $A$ *regular* $==> A^R$ *regular*.

    Recall that a language is called a *regular language* $<==>$ it is recognized by a DFA (or an equivalent NFA), meaning $A$ has a Deterministic Finite Automata $M = (S, Sigma, delta, s_0, F)$ s.t. $L(M)=A$

    We can construct an NFA $N$ by:

    + Adding a start state $q_0$, and connecting it to the accept states of $M$, such that $delta(q_0, epsilon) = {f in F}$, and $delta(q_0, c) = emptyset, forall c in Sigma$
    + Remove $f in F$ no longer accept states
    + Reverse all the pre-existing edges of $M$
    + Make $s_0$ into an accept state in $N$

    The resulting NFA would be accept $w^R$ by construction, and therefore would recognize $A^R$.

    Since an NFA recongizes $A^R ==> A^R$ is a regular language.
  ]
)

#pagebreak()
#exercise(
  number: "06 [10 points]",
  problem:  [Given $k>=1$, consider the language $A_k$ over the alphabet `{a,b}`:
    $ A_k = {w | w "contains an" mono(a) "which is exactly" k "places from the end"} $
    Given any $k$, give the *formal description* of an NFA with $k+1$ states for $A_k$.
  ],
  solution: [The formal description of an NFA with $k+1$ states for $A_k$ would be
    $ N_k = (S, Sigma, delta, s_0, F) $
    - $S: {s_0, s_1, ..., s_k}$
    - $Sigma: {a, b}$
    - $delta: S times Sigma_epsilon -> Rho(S):$

    #align(center,
      table(
        columns: 3,
        align: center + horizon,
        inset: 6pt,
        [],`a`, `b`,
        $s_0$,${s_0,s_1}$,$s_0$,
        $s_1$,$s_2$, $s_2$,
        $s_2$,$s_3$, $s_3$,
        "...","...","...",
        $s_i$,$s_(i+1)$,$s_(i+1)$,
        "...","...","...",
        $s_(k-1)$,$s_k$,$s_k$,
        $s_k$,$emptyset$,$emptyset$,
      )
    )
    - $s_0$ is the start state
    - $F subset.eq S: {s_k}$

    \
    This NFA would non-deterministically try to "guess" the correct `a` to branch from $s_0->s_1$. If it guesses correctly (It takes the transition on an `a` that is _exactly_ $k$ places from the end), it can deterministically land on the accept state by taking the $k$-step path from $s_1 -> s_k$.
  ]



)
