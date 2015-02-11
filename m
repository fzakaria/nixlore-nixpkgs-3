From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Merge nix-shell and build environments of haskell derivations
Date: Wed, 11 Feb 2015 17:53:22 +0000
Message-ID: <6307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6307
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an experiment to merge the `.env` and the normal build environment of packages by using `ghcWithPackages` for building too. The duplication of store paths is avoided by building the wrapper in a temporary directory directly while building the derivation itself. The advantages of this approach are:
- You can use `nix-shell` on normal derivations and don't need to deal with the `.env` attribute
- There now is only one approach in Nixpkgs' haskell packaging to make GHC find libraries: building a symlinked package db. This ensures that there is no package that builds but doesn't work with the wrapper.
- We don't need GHC_PACKAGE_PATH, which doesn't work well with cabal-install

I've successfully build all packages from https://github.com/peti/ci/blob/master/haskell-nixpkgs.nix with `big = false` with the new builder. Of course this means that any changes to the wrapper also require recompilation of all haskell packages, but the wrapper doesn't change that often anyway. The wrapper for the old haskellPackages set was changed last in November 2013, for example, which is over a year ago.

/cc @peti and anyone else interrested in haskell nixpkgs packaging.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6307
base-commit: e088fd0314967855f14f01bd33c99e63ed5dfe51
