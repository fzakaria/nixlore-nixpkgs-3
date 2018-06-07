From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doc: explain assert condition -> package != null;
Date: Thu, 07 Jun 2018 22:35:47 +0000
Message-ID: <41650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41650
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
There are a plethora of:
```nix
{ enableFeature ? false, package ? null
}:

assert enableFeature -> package !=null;
```
And this assertion broke my head for a long time. Major part of the year.

I know some Haskell.
I was a Haskell/NixPkgs/Nix/NixOps DevOps, contributed to some number of Nixpkgs, become a maintainer of some packages.

I dig into this question a couple of times, and extracted sort-of answer.
I found Dolstra explanation somewhere on GitHub couple of times. That is hard to find, even when you specifically look for it.

But. I still didn't understood that assertion fully.

Until I admitted dumbness and asked in the chat room.

`->` can be a sign of a function, a sign of a binding, and a sign of implication.

But because of what is the resulting expression: `package !=null;` - it is not a result, it does not evaluate to anything, it is not used. I thought that `->` is probably or a binding, or a function sign, but it behaved as an assertion, which broke my head completely.

Please write something in lines:

There are number of option->dependency, option->option checks in the code.
```nix
{ enableFeature ? false, package ? null
}:

assert enableFeature -> package !=null;
```
`->` is the sign of implication
So assertion can be read as (if enableFeature _== True_ then _test that_ package !=null).
This `accert` structure checks that when condition is true package must be used in the expression.

And if, after binding values to variables, expression `package !=null` evaluates to `False`, so all that `assert` expression evaluates to `False`, which puts False in the global scope on that Nix (package) expression, which as result throws Error, so evaluation/build stops.

That is how that `accert` structure guides the options conditions.

If that `accert` is one - it is probably useless, as it tests the already working  code that has logical expressions (`optional`) in it and that evaluates normally.

Number of `accert`s are needed to sort-out collisions between options of the package, for example when one option requires package to be included, and other option - to be excluded, and the third...

---

And moreover.

Manual shows:
```nix
assert e1; e2;
```

Which is the same as
```nix
assert e1 -> e2;
```

Which multiplies confusion, that `->` must be some special sign for some special case of `accert`.
### Steps to reproduce

Read the Nixpkgs code.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41650
