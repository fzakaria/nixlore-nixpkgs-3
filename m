From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC 8.4.1 overrides not being applied consistently
Date: Wed, 07 Feb 2018 06:51:13 +0000
Message-ID: <34691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34691
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When building individual packages the overrides in https://github.com/NixOS/nixpkgs/pull/34404 seem to be working correctly, but when building multiple packages the overrides don't seem to be taking effect.

### Steps to reproduce

This expression works:
```nix
let
  inherit (import <nixpkgs> {}) fetchFromGitHub;
  nixpkgs = import (fetchFromGitHub {
    owner  = "NixOS";
    repo   = "nixpkgs";
    rev    = "a9268dd694c27700c78b2f14136493a935b738aa";
    sha256 = "01wfrirg5yxrx48n4g7fp9yazk54nja1yvf5j9si4pskh47xs3m9";
  }) {};
  haskellPackages = nixpkgs.haskell.packages.ghc841.extend (self: super: {
    haskell-src-exts  = self.callCabal2nix "haskell-src-exts" (nixpkgs.fetchFromGitHub {
      owner  = "haskell-suite";
      repo   = "haskell-src-exts";
      rev    = "935f6f0915e89c314b686bdbdc6980c72335ba3c";
      sha256 = "1v3c1bd5q07qncqfbikvs8h3r4dr500blm5xv3b4jqqv69f0iam9";
    }) {};
  });
in
haskellPackages.ghcWithPackages (p: [ p.haskell-src-exts ])
```
This one does not:
```nix
let
  inherit (import <nixpkgs> {}) fetchFromGitHub;
  nixpkgs = import (fetchFromGitHub {
    owner  = "NixOS";
    repo   = "nixpkgs";
    rev    = "a9268dd694c27700c78b2f14136493a935b738aa";
    sha256 = "01wfrirg5yxrx48n4g7fp9yazk54nja1yvf5j9si4pskh47xs3m9";
  }) {};
  haskellPackages = nixpkgs.haskell.packages.ghc841.extend (self: super: {
    haskell-src-exts  = self.callCabal2nix "haskell-src-exts" (nixpkgs.fetchFromGitHub {
      owner  = "haskell-suite";
      repo   = "haskell-src-exts";
      rev    = "935f6f0915e89c314b686bdbdc6980c72335ba3c";
      sha256 = "1v3c1bd5q07qncqfbikvs8h3r4dr500blm5xv3b4jqqv69f0iam9";
    }) {};
  });
in
haskellPackages.ghcWithPackages (p: [ p.hlint ])
```
## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.77, NixOS, 17.09.2875.c2b668ee726 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.12pre5873_b76e282d`
 - channels(vaibhavsagar): `"nixpkgs-unstable-18.03pre121255.45a85eaceb"`
 - channels(root): `"nixos-17.09.2875.c2b668ee726"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34691
