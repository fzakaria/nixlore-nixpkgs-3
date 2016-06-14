From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: samsung cups drivers fail to build due tu cups/gcc package changes (multiple outputs)
Date: Tue, 14 Jun 2016 23:49:37 +0000
Message-ID: <16238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16238
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In commit 5787ac63649e4e3f11b70f44fa66c7b304956c86 multiple outputs were introduced to cups.

Because output "out" is not "default" one, driver cannot be build anymore. I'm not sure why but switching the order of outputs in cups breaks cups build. I tried to fix driver package and I used `{cups.out}` instead of `{cups}`, this helped partially.

Looks like the same happened to some system libraries and samsung driver cannot find "libstdc++" anymore.

```
++ echo 'Patching ELF file: x86_64/smfpnetdiscovery'
Patching ELF file: x86_64/smfpnetdiscovery
++ patchelf --set-interpreter /nix/store/68gvzfvm4886b4ni6wfl1j5n9di69zid-glibc-2.23/lib/ld-linux-x86-64.so.2 --set-rpath /nix/store/zpg6x8x2a840nzrl3cq5mly1l7cvvkjy-cups-2.1.3/lib:/nix/store/bxn5llxrp47cxws5zj20nrwig28g6qw6-gcc-5.3.0/lib:/nix/store/6mmslibwczk3y4sdnxv5549pz9l1jcqq-gcc-wrapper-5.3.0/lib:/nix/store/65sxr06rmq3i96lmd8pclvc1jzyh1gc8-glibc-2.23-dev/lib x86_64/smfpnetdiscovery
++ ldd x86_64/smfpnetdiscovery
++ grep 'not found'
    libstdc++.so.6 => not found
++ exit 1
```

Original build command:

```
  32     my_patchelf \                                                               
  33       --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \             
  34       --set-rpath ${cups}/lib:$(cat $NIX_CC/nix-support/orig-cc)/lib:${stdenv.glibc}/lib \
  35       - ${arch}/{pstosecps,rastertospl,smfpnetdiscovery}
```

I tried to fix it like (but without any luck):

```
    31     my_patchelf \                                                               
    32       --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \             
!   33       --set-rpath ${cups.out}/lib:$(cat $NIX_CC/nix-support/orig-cc)/lib:${stdenv.cc}/lib:${stdenv.glibc}/lib \
    34       - ${arch}/{pstosecps,rastertospl,smfpnetdiscovery}
```
1. Should "out" be used as first output for backward compatibility?
2. How to include libstdc++ properly?
### Steps to reproduce

nix-env -iA nixos.samsung-unified-linux-driver_1_00_37
## Technical details
- System:16.09pre84674.fbde3a7 
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre85363.886c03a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16238
