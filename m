From: "albertov" <albertov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ld.gold crashes or produces invalid executables when Musl is used as a libc
Date: Wed, 24 Oct 2018 18:43:29 +0000
Message-ID: <49071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49071
X-GitHub-Login: albertov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`ld.gold` crashes or produces invalid executables when using the musl libc. This prevents the use of musl and GHC on `armv7l` (where it also manifests itself) since GHC requires `ld.gold` on that platform to work around https://sourceware.org/bugzilla/show_bug.cgi?id=16177

This also affects `lld` from LLVM 4 apparently

### Steps to reproduce
```sh
nix-build -E 'let pkgs = (import <nixpkgs> {}).pkgsMusl; in pkgs.hello.overrideDerivation(_: {CFLAGS="-fuse-ld=gold";})'
```
The above command either fails (on a bare-metal x86_64 system) or produces an executable which segfaults at start (on a x86_64 system running on VM in a laptop). Interestingly, if one passes `-static_libgcc` the produced executable is apparently correct inside the VM but also fails to be created on the bare-metal machine.

## Technical details
```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.78, NixOS, 18.09.1007.f8d156f44fb (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1pre6377_954d1f4d`
 - channels(root): `"nixos-18.09.1007.f8d156f44fb"`
 - channels(alberto): `"nixos-18.03pre120031.7ebacd1a43, nixpkgs-18.03pre119383.eafd703a63"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
The above system is the desktop bare-metal one

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49071
