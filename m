From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-ide-engine reports "can't find package database at $packageConfDir"
Date: Sun, 10 Feb 2019 22:28:07 +0000
Message-ID: <55539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55539
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've had some issues using `haskell-ide-engine` that seem related to using a Nix-installed GHC. In particular, it always gives me the message in the title.

It seems like the issue is with ghc-mod:
https://github.com/haskell/haskell-ide-engine/blob/e1aeb180ab8065bd6a8413e050c6277191d0d33f/src/Haskell/Ide/Engine/Plugin/GhcMod.hs#L190

See also https://github.com/domenkozar/hie-nix/issues/36 and https://github.com/emacs-lsp/lsp-haskell/issues/28

### Steps to reproduce
```
nix-env -iA hies -f https://github.com/domenkozar/hie-nix/tarball/master
git clone https://github.com/GaloisInc/parameterized-utils; cd parameterized-utils
nix-shell -p haskellPackages.cabal2nix --run "cabal2nix . > default.nix"                                                                               
```
Make this `shell.nix`:
```
{ pkgs ? import <nixpkgs> { } }:
pkgs.haskellPackages.callPackage ./default.nix { }
```
Then run emacs with lsp-haskell.

## Technical details
```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.97, NixOS, 18.09.2123.13050bedc49 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(siddharthist): `"unstable-19.03pre164964.b0f40b78513"`
 - channels(root): `"nixos-18.09.2123.13050bedc49"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55539
