From: "VlachJosef" <VlachJosef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Listing of haskell packages don't work on MacOS
Date: Sun, 12 Mar 2017 14:26:40 +0000
Message-ID: <23794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23794
X-GitHub-Login: VlachJosef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As a newcomer to nixpkgs and MacOS user I've followed manual how to install [haskell packages](http://nixos.org/nixpkgs/manual/#how-to-install-haskell-packages). Unfortunately second command in tutorial which is supposed to list available Haskell packages fails to execute:
```
$ nix-env -f "<nixpkgs>" -qaP -A haskellPackages
error: attribute ‘llvm-general-darwin’ missing, at /nix/store/.../haskell-modules/configuration-nix.nix:231:10
```
This was broken by refactoring done by @bennofs in the commit: https://github.com/NixOS/nixpkgs/commit/57507f08e8f297d700c4c508b495490ad86263d5

### Steps to reproduce

Run command `nix-env -f "<nixpkgs>" -qaP -A haskellPackages` on MacOS.

## Technical details

* System:   OS X 10.11.5 / Darwin 15.5.0
* Nix version: 1.11.7
* Nixpkgs version: 17.09pre102737.c31c11e

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23794
