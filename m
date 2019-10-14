From: "druimalban" <druimalban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: applications/editors/mg is broken on darwin
Date: Mon, 14 Oct 2019 19:11:33 +0000
Message-ID: <71136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71136
X-GitHub-Login: druimalban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The package `mg` is broken on darwin

**To Reproduce**
1. nix-env -iA nixpkgs.mg

**Expected behavior**
The package should install, but it attempts to build the derivation from source (as it obviously isn't cached), and then fails.

**Build log**
```
building '/nix/store/cfnfqnwiwwnb8c6hzfnfkrmwxwvi2xly-mg-20171014.drv'...
unpacking sources
unpacking source archive /nix/store/5nypk0lfxqx8xwkpd27qma01568zlrpf-mg-20171014.tar.gz
source root is mg-20171014
setting SOURCE_DATE_EPOCH to timestamp 1507982513 of file mg-20171014/README.md
patching sources
configuring
no configure script, doing nothing
building
build flags: -j4 -l4 SHELL=/nix/store/5cxnav5r00f9w7kh1nyfv55vajqzwyyy-bash-4.4-p23/bin/bash PKG_CONFIG=/nix/store/xms65ifdiaxd45paqwmh9hig4yzrj9zj-pkg-config-0.29.2/bin/pkg-config
clang -O2 -pipe -g -Wall -Wno-strict-aliasing -Wno-deprecated-declarations -DREGEX -D_GNU_SOURCE -DLIBBSD_OVERLAY -isystem /nix/store/a9zswhinyrzmqc560qk9sfj6a4c7m3n5-libbsd-0.9.1/include/bsd -D__dead=__dead2 -c autoexec.c
In file included from autoexec.c:10:
In file included from /nix/store/a9zswhinyrzmqc560qk9sfj6a4c7m3n5-libbsd-0.9.1/include/bsd/string.h:28:
In file included from /nix/store/3j24bxhc35hwcby810ah2khihk4pl2ia-Libsystem-osx-10.12.6/include/string.h:182:
In file included from /nix/store/3j24bxhc35hwcby810ah2khihk4pl2ia-Libsystem-osx-10.12.6/include/strings.h:92:
/nix/store/a9zswhinyrzmqc560qk9sfj6a4c7m3n5-libbsd-0.9.1/include/bsd/string.h:57:6: error: conflicting types for 'strmode'
void strmode(mode_t mode, char *str);
     ^
/nix/store/3j24bxhc35hwcby810ah2khihk4pl2ia-Libsystem-osx-10.12.6/include/string.h:164:7: note: previous declaration is here
void     strmode(int __mode, char *__bp);
         ^
1 error generated.
make: *** [GNUmakefile:63: autoexec.o] Error 1
builder for '/nix/store/cfnfqnwiwwnb8c6hzfnfkrmwxwvi2xly-mg-20171014.drv' failed with exit code 2
error: build of '/nix/store/cfnfqnwiwwnb8c6hzfnfkrmwxwvi2xly-mg-20171014.drv' failed
```

**Additional context**
I did manage to build this some months ago from the source repo - there are at least two portable `mg` versions that I know of, both being similar apart from a few patches and build changes. I believe this is related to the two definitions of the same function, in libbsd and in the system libraries.

Homebrew and macports carry https://github.com/ibara/mg. Fink does not package it. Debian and many Linux distributions carry https://github.com/hboetes/mg. NetBSD pkgsrc carries the hboetes version albeit from 2011 (!). 

This applies to the same version in 19.09 and nixpkgs-unstable.

Maintainer information:
```yaml: 
- nixpkgs.mg
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71136
