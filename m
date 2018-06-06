From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal-install and hackage-security try to use different Cabal versions (GHC 8.4.x)
Date: Wed, 06 Jun 2018 14:48:27 +0000
Message-ID: <41588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41588
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to build `cabal-install` with GHC 8.4.3 (and 8.4.2) fails because `hackage-security` and `cabal-install` try to use a different version of `Cabal` which leads to the following error:
```
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package cabal-install (cabal-install-2.2.0.0) requires Cabal-2.2.0.1
      package hackage-security (hackage-security-0.5.3.0-2nbBGnz0c9K55PQzv6EY1) requires Cabal-2.2.0.1-302vnEvwKgd3FEKLIV6HbI
```
You can find the full log (and the `default.nix` that initially caused this error but as mentioned in the steps to reproduce below, you don’t need this) at https://gist.github.com/cocreature/12a4d80cfe5c73aa6ec36b7add413e4b.

I am not overriding anything in any of those three packages so I’m not sure how this happens.

### Steps to reproduce

Run `NIX_PATH=nixpkgs=/path/to/nixpkgs nix-shell -p 'with import <nixpkgs> {}; haskell.packages.ghc843.cabal-install'` with nixpkgs at commit 3b1e15140c574c01ae25835b934fe71be3376877 (the most recent as of a few hours ago).

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.12-1-ARCH, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(moritz): `""`
 - channels(root): `"nixpkgs-18.09pre140156.0e6fb50954b"`
 - nixpkgs: `/home/moritz/code/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41588
