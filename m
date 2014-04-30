From: "ltoth" <ltoth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskellPackages.threepennyGui: Fix by requiring aeson-0.6.2.1
Date: Wed, 30 Apr 2014 23:50:54 +0000
Message-ID: <2459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2459
X-GitHub-Login: ltoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package did not build for me, as the cabal file has `build-depends: aeson == 0.6.*` and the NixPkgs `aeson` version is a more recent 0.7.\* one.  I tried adding `jailbreak = true` to the `threepennyGui` Nix expression, but it looks like the old(er) version of `aeson` is in fact required (the interface changed), so I added a Nix expression for the old version and changed `threepennyGui` to depend on that specific version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2459
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
