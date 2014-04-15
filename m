From: "ltoth" <ltoth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] haskellPackages: New expressions for ipprint, Extra, bzlib, Unixutils
Date: Tue, 15 Apr 2014 00:17:50 +0000
Message-ID: <2264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2264
X-GitHub-Login: ltoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are just the output of `cabal2nix` except that:
1. I had to change the auto-detected dependency in `haskellPackages.bzlib` from `bz2` (in [`bzlib.cabal`](http://hackage.haskell.org/package/bzlib-0.5.0.4/bzlib.cabal) since the name of the library is `libbz2.so`) to `bzip2` (the name of the Nix expression)
2. Similarly, I had to change the auto-detected dependency in `haskellPackages.Unixutils` from `crypt` (as specified in [`Unixutils.cabal`](http://hackage.haskell.org/package/Unixutils-1.52/Unixutils.cabal)) to `glibc`.  I'm not sure if this is the best way to do this — let me know if it's not.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2264
base-commit: 6376ac57d881b96c9caaf35e44d1b6ea7fce3e3e
