From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages_testing.perf (5.1.0-rc7) fails to compile
Date: Fri, 03 May 2019 20:01:21 +0000
Message-ID: <60891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60891
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
  CC       ui/setup.o
  LINK     libtraceevent.a
  CC       scripts/perl/Perf-Trace-Util/Context.o
  CC       arch/x86/util/header.o
  CC       arch/x86/tests/regs_load.o
  CC       arch/x86/util/tsc.o
  CC       arch/x86/tests/dwarf-unwind.o
  CC       ui/helpline.o
util/annotate.c:1689:10: fatal error: dis-asm.h: No such file or directory
 #include <dis-asm.h>
          ^~~~~~~~~~~
compilation terminated.
mv: cannot stat 'util/.annotate.o.tmp': No such file or directory
make[4]: *** [/build/linux-5.1-rc7/tools/build/Makefile.build:97: util/annotate.o] Error 1
make[3]: *** [/build/linux-5.1-rc7/tools/build/Makefile.build:139: util] Error 2
make[3]: *** Waiting for unfinished jobs....
```
### Steps to reproduce

`nix build nixpkgs.linuxPackages_testing.perf`, f40a559cbb6c1dffe144cb4c77ff5e5a443e632f

## Technical details

`dis-asm.h` should come from binutils, so presumably we're missing something here...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60891
