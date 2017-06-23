From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] haskell infra: Fix cross compilation to work with new system
Date: Fri, 23 Jun 2017 19:47:51 +0000
Message-ID: <26799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26799
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

This is a re-doing of the Haskell support for cross compilation to fit in with my other cross refactoring. As a cheat sheet, with the new system:

 - Getting a cross compiler: `haskell.packages.ghc{HEAD,821}.ghc`, or `buildPackages.haskell.compiler.ghc{HEAD,821}.ghc`
 - Getting a cross-compiled package: `haskell.packages.ghc{HEAD,821}.fooBarBaz`

There's other PRs that need to be merged first, but I am opening this now so people can get a flavor for what's to come.

Fixes #21874

##### Things to do

###### Optional changes

- [x] ~~Get rid of `--with` flags.~~ Actually, the `--with` flags are needed for GHC's own dynamic linker, long story short.

- [x] Add tests (for both Linux and Darwin) in `pkgs/top-level/release-cross.nix`. Linux should work right now, and darwin Later. Done for GHC 8.2.2 and GHC HEAD from x86_64 linux to 32-bit and 64-bit arm.

- [x] Update to a newer GHC commit with @bgamari's and @angerman's fixes (thanks!) so this actually builds. GHC HEAD is good to go, but GHC 822 needs one more patch to land to I have a more permanent URL: https://phabricator.haskell.org/D4287

###### Misc simple things

- [x] Update other GHCs likewise
- [x] Use `configurePlatforms` to control passing of `--build`, `--host`, and `--target`.
- [x] A few more misc changes to utilities like `hackage2nix`.
- [x] Break history into more separate commits?
- [x] `targetPrefix` is bound on GHC, so we don't need to recompute it all over the place.
- [x] Do make sure all `crossPrefix` or `prefix`, from earlier versions, are gone

------

CC @expipiplus1 @dtzWill @dhess

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26799
base-commit: 931a0b8be80661902baefb3e7d55403be893e0e6
