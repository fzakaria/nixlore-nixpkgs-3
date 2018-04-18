From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Wed, 18 Apr 2018 01:22:53 +0000
Message-ID: <37252.c382213108@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#issuecomment-382213108
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra
Nix lang is untyped lambda calculus with some unusual syntax and builtins. Meanwhile, semantically, NixOS "types" are strictly more powerful than the types of typed lambda calculus because they span two evaluation phases (type checking and normalization). Nix will have to implement either of (from the top of my head, maybe there are more options)

- an equivalent of Haskell's type classes (or some other inference engine, e.g. something like Agda's) with all the Prolog and "Prolog compilation" evaluation passes they require
- direct type-to-data reflection (Which is likely to be logically inconsistent. But "Who cares, nix is not a proof checker!" Right? But I'm repelled by the idea of making nix into something that can not be made into a proof checker since I do want to prove proofs about NixOS, eventually.)

to implement typed `type.*` merges without duplicating already inferable information. That will require substantial changes to nix language syntax and semantics. E.g. Haskell's type classes, AFAICS, will make "one file = one term" design principle impossible (and I like it a lot).

Hence, I think that the argument "this should be implemented in nix" is invalid because to implement this in nix requires a semantically very different nix.

I do agree that simple (or maybe not so simple) type checker would be nice anyway (and I plan to implement it in the next 3-4 years if nobody else does it before). Also, lists should get ","s, all attrsets should drop ";"s and "?"s for ","s and "="s (`{ a ? term, b ? term, c ? term }: term`, but `{ a = term; b = term; c = term; }` Eh?), lambdas should allow lambdas, and then nix shall become a dialect of Haskell with in-place structure definitions.

@Profpatsch
This patchset is awesome. I think `types-simple` should replace `types`, `evalModules` to do type checking bugs me a lot. Please, continue.
I will replace `types` with this and then steal this to SLNOS if nixpkgs rejects this and/or you abandon it. But, please, continue.
