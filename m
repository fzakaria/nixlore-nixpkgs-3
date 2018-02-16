From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc cross-compiling fails with -fself-test error
Date: Fri, 16 Feb 2018 08:17:15 +0000
Message-ID: <35029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35029
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Strange error when trying to cross-compile gcc7 to AArch64. May well be another thing yet to be worked out in the new cross-compilation support, but it's a little odd: at one point the build tries to run `gcc -fself-test=...`, and it fails because gcc doesn't recognise that command. Can anyone explain this?

### Steps to reproduce
```
$ cd nixpkgs
$ cat cross.nix
let
  aarch64 = rec {
    config = "aarch64-linux-gnu";
    bigEndian = false;
    arch = "aarch64";
    withTLS = true;
    libc = "glibc";
    platform = nixpkgs.lib.systems.platforms.aarch64-multiplatform;
    inherit (platform) gcc;
    openssl.system = "linux-generic64";
  };

  nixpkgs = import ./default.nix { crossSystem = aarch64; };
in rec {
  stdenv = nixpkgs.stdenv;
  linux = nixpkgs.linux;

  foo = stdenv.mkDerivation rec {
    name = "foo";
    # (The kernel always builds with gcc7, so this causes gcc7 to be built.)
    buildInputs = [linux];
  };
}
$ nix-shell -A foo cross.nix
```
Build log is here: https://www.devever.net/~hl/f/gcc-cross-20180216.log

This is with nixpkgs master.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.14, NixOS, 17.09.3008.c831224528c (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3008.c831224528c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35029
