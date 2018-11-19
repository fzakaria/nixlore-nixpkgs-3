From: "whohoho" <whohoho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gperf crosscompiling fails (bash: ar: command not found)
Date: Mon, 19 Nov 2018 16:53:23 +0000
Message-ID: <50749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50749
X-GitHub-Login: whohoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

i686-unknown-linux-gnu-g++ -g -O2 -I. -c ./hash.cc
  GEN      lib/stdlib.h
source root is autoconf-2.69
  GEN      lib/string.h
rm -f libgp.a
ar rc libgp.a getopt.o getopt1.o getline.o hash.o
/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash: ar: command not found
make[1]: *** [Makefile:72: libgp.a] Error 127
make[1]: Leaving directory '/build/gperf-3.0.4/lib'
make: *** [Makefile:33: all] Error 2
setting SOURCE_DATE_EPOCH to timestamp 1335323187 of file autoconf-2.69/ChangeLog
patching sources
configuring
  GEN      lib/sys/stat.h
builder for '/nix/store/clijzzs1s4wb0mx13vcchcf2sq8wlcif-gperf-3.0.4-i686-unknown-linux-gnu.drv' failed with exit code 2



### Steps to reproduce

in nixops:

nixpkgs.crossSystem.system = "i686-linux";


## Technical details

nixos-unstable channel
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.11, NixOS, 19.03pre-git (Koi)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50749
