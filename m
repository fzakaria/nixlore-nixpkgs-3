From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to cross compile pkgs.gcc
Date: Tue, 25 Apr 2017 17:04:21 +0000
Message-ID: <25212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25212
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

One is unable to cross compile a native wrapped gcc.

### Steps to reproduce

Given `cross.nix` in the nixpkgs root
```nix
let
  aarch64 = rec {
    config = "aarch64-linux-gnu";
    bigEndian = false;
    arch = "aarch64";
    withTLS = true;
    libc = "glibc";
    platform = (import ./lib/systems/platforms.nix).aarch64-multiplatform;
    inherit (platform) gcc;
    openssl.system = "linux-generic64";
  };
in
import <nixpkgs> {
  crossSystem = aarch64;
}
```
The command `nix-instantiate --show-trace cross.nix -A pkgs.gcc` fails with the following error message:
```
error: while evaluating the attribute ‘shell’ of the derivation ‘gcc-wrapper-5.4.0-aarch64-linux-gnu-aarch64-linux-gnu’ at /tmp/src/nixpkgs/pkgs/stdenv/adapters.nix:87:11:
value is a string while a set was expected, at /tmp/src/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:283:13
```
It is possible to build `pkgs.gcc.cc` however.

It is possible to build `pkgs.buildPackages.gcc` too.

It is possible to build `pkgs.gcc` without `crossSystem` being set.

## Technical details

* System: 17.03.945.5acb454e2a (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.09pre-git

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25212
