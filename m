From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross-compiling native gcc for AArch64 fails with "unable to emulate HF" error
Date: Sun, 18 Feb 2018 12:39:39 +0000
Message-ID: <35106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35106
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This follows on from #35029 which is no longer happening. Probably yet another thing yet to be worked out in the new cross-compilation support. @Ericson2314 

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
Build log is here: https://www.devever.net/~hl/f/gcc-cross-20180218.log

This is with nixpkgs master (`7c2b2ddd683686f713807d6d0b2f62c71174afac`).

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.14, NixOS, 17.09.3023.c882c4dd55e (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3023.c882c4dd55e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35106
