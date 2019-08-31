From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] lib.makeOverridable: Propagate function arguments
Date: Sat, 31 Aug 2019 04:39:31 +0000
Message-ID: <67809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67809
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Propagate the arguments of `f` to `(makeOverridable f args).override`

This allows people to query what arguments they can override for
derivations without having to look at the nix expression with

```
nix-repl> lib.functionArgs pkgs.hello.override
{ fetchurl = false; stdenv = false; }
```

- If `f args` is a function, propagates its arguments to
`makeOverridable f args`

This allows querying function arguments even after it's been
makeOverridable'd. E.g.

```
nix-repl> lib.functionArgs pkgs.fetchgit
{ branchName = true; deepClone = true; fetchSubmodules = true; ... }
```

This is a continuation of https://github.com/NixOS/nixpkgs/pull/47535, this time with correct behavior even when `.overrideDerivation` or `.overrideAttrs` is used.

I took the liberty to remove the `overrideDerivation = throw "overrideDerivation not yet supported for functors";` while I'm at it.

Ping @nbp @Profpatsch 

###### Things done

- [x] Double-checked to make sure the code doesn't change any behavior

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67809
base-commit: cdc963c5f3693eabffc9e6a3488d203d461ac09e
