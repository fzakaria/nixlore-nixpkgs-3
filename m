From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell: Multi-package development environments
Date: Sun, 08 Nov 2015 21:42:19 +0000
Message-ID: <10902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10902
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's often nice to work on multiple packages at the same time, where some of those packages depend on others of them. I hear Cabal wants to better support such a development idiom some day, but we can get a head start right now.

The basic task is given a set of packages `P`, we want the following package in our environment: `(Union_{q in Q} deps(q)) \ Q` I propose an implementation like the following:

``` nix
pkgSet: listofAttrs: let
  perms = /*all permutations of listofAttrs */;
  mkPkgSet = attr: rest: pkgSet.overrride {
    overrides = listToAttrs (map (a: { name = a; value = null; }) rest);
  };
  pkgs = map (as: mkPkgSet (head as) (tail as).${head as}) perms;
in union (map (p: p.deps) pkgs)
```

The idea is given a list of package (attributes in the package set). Get a build plan for each package with the others "nulled out". Then union all those packages together.

In a future where we have package functions, and we can make one package set with all the packages "nulled out", and then callPackage each package fun to define `pkgs`.

``` nix
pkgSet: listofAttrs: let
  pkgSet2 = pkgSet.overrride {
    overrides = listToAttrs (map (a: { name = a; value = null; }) listofAttrs);
  };
  pkgs = map (p: pkgSet2.callPackage pkgSetFuns.${p} {}) listofAttrs;
in union (map (p: p.deps) pkgs)
```

Hopefully this makes some sense :).

CC @peti @pchiusano

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10902
