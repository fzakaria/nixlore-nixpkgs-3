From: "maksbotan" <maksbotan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC-8.6.5 can't build time-compat due to dependency conflict
Date: Fri, 13 Mar 2020 16:55:27 +0000
Message-ID: <82501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82501
X-GitHub-Login: maksbotan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried a simple thing -- open `nix-shell` with GHC 8.6.5 and `cabal-install`. However, it fails to build `time-compat` package due to dependency conflict:
```
Configuring time-compat-1.9.2.2...
CallStack (from HasCallStack):
[CUT]
Setup: Encountered missing dependencies:
base-compat >=0.10.5 && <0.11
```
This happens both on macOS and Linux (Gentoo, not NixOS). But GHC 8.8.2 is okay.

Forcing older `base-compat` in `shell.nix` helps:
```nix
with import <nixpkgs> {};
let h = haskell.packages.ghc865.extend (self: super: {
  base-compat = self.callHackage "base-compat" "0.10.5" {};
  base-compat-batteries = self.callHackage "base-compat-batteries" "0.10.5" {};
}); in
let ghcWithCabal = h.ghcWithPackages (p: [p.cabal-install]); in
mkShell {
  buildInputs = [ghcWithCabal];
}
```
### Steps to reproduce

This fails:
```console
$ nix-shell '<nixpkgs>' -p 'haskell.packages.ghc865.ghcWithPackages (p: [p.cabal-install])'
```
This succeeds:
```console
$ nix-shell '<nixpkgs>' -p 'haskell.packages.ghc865.ghcWithPackages (p: [p.cabal-install])'
```
## Technical details
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.2`
 - channels(maksbotan): `"nixpkgs-20.09pre216412.04d6123309f"`
 - nixpkgs: `/Users/maksbotan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82501
