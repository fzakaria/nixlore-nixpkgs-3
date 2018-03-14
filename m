From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libgcc_s is from bootstrap tools??
Date: Wed, 14 Mar 2018 00:58:21 +0000
Message-ID: <36947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36947
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Time for a libgcc package? :grin:

We probably want to have libgcc_s matching our compiler (and not frozen to whatever is in our bootstrap tools).

diffoscope between libgcc_s.so.1 in stdenv.cc.cc.lib and glibc: https://gist.github.com/dtzWill/596b43d5c16178f570b5357e941ea587

Note that this libgcc_s (the old one from gcc 5.3 apparently) is what everything links to (that needs it), easy example is lzip.

https://github.com/NixOS/nixpkgs/blob/25edc476fd9fe1bd8bedf571d218ba4f27fb5a27/pkgs/development/libraries/glibc/default.nix#L36
(Comment suggests the glibc used in stdenv won't be copied like this, but that's not true)

A separate libgcc package (or compiler-rt? :D) would be best, but if nothing else we probably should use a libgcc that matches our compiler.

### Steps to reproduce

```console
$ nix build -f channel:nixos-unstable glibc
$ readelf -a ./result/lib/libgcc_s.so.1
...
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000000e (SONAME)             Library soname: [libgcc_s.so.1]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.23/lib]
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36947
