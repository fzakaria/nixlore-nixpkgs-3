From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SML/NJ does not compile on Mac
Date: Mon, 06 Jun 2016 06:33:54 +0000
Message-ID: <16018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16018
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I trie to compile SML/NJ on Mac, I get the error below. It seams to be a x86 related issue. Is there a way to compile SML/NJ on a 64-Bit machine?

```
nix-env -iA nixpkgs.smlnj 
installing ‘smlnj-110.79’
these derivations will be built:
  /nix/store/1wpgvxabl6wagc80v4caq47z7r7jfqn2-MacOSX10.9.sdk.drv
  /nix/store/cfq25rc0086csa7najp0jfi9zfnbkr7r-smlnj-110.79.drv
building path(s) ‘/nix/store/ajpv8kn80c3ka4m6lchzp3zpmh27d6ls-MacOSX10.9.sdk’
[...]
echo "v-x86-darwin" > v-x86-darwin
cc -m32 -std=c99 -c -g -O2 -D_DARWIN_C_SOURCE -mmacosx-version-min=10.6 -I../config -I../objs -I../include ../config/gen-common.c
cc -m32 -std=c99 -g -O2 -D_DARWIN_C_SOURCE -mmacosx-version-min=10.6 -DHOST_X86 -DTARGET_X86 -DOPSYS_UNIX -DOPSYS_DARWIN -DGNU_ASSEMBLER -DDLOPEN -DINDIRECT_CFUNC -I../config -I../objs -I../include -o gen-sizes ../config/gen-sizes.c gen-common.o
ld: warning: ld: warning: ignoring file /nix/store/d6pmsgblamr0wfvpdzikv8xnlfs5sjym-Libsystem-osx-10.9.5/lib/crt1.10.6.o, file was built for x86_64 which is not the architecture being linked (i386): /nix/store/d6pmsgblamr0wfvpdzikv8xnlfs5sjym-Libsystem-osx-10.9.5/lib/crt1.10.6.oignoring file /nix/store/d6pmsgblamr0wfvpdzikv8xnlfs5sjym-Libsystem-osx-10.9.5/lib/libSystem.dylib, file was built for x86_64 which is not the architecture being linked (i386): /nix/store/d6pmsgblamr0wfvpdzikv8xnlfs5sjym-Libsystem-osx-10.9.5/lib/libSystem.dylib

Undefined symbols for architecture i386:
  "___stderrp", referenced from:
      _main in gen-sizes-e0508f.o
      _OpenFile in gen-common.o
      _main in gen-sizes-e0508f.o
      _OpenFile in gen-common.o
  "_exit", referenced from:
      _main in gen-sizes-e0508f.o
      _OpenFile in gen-common.o
  "_fclose", referenced from:
      _CloseFile in gen-common.o
  "_fopen$DARWIN_EXTSN", referenced from:
      _OpenFile in gen-common.o
  "_fprintf", referenced from:
      _main in gen-sizes-e0508f.o
      _OpenFile in gen-common.o
      _CloseFile in gen-common.o
  "_fputc", referenced from:
      _main in gen-sizes-e0508f.o
      _OpenFile in gen-common.o
      _CloseFile in gen-common.o
  "_fwrite", referenced from:
      _main in gen-sizes-e0508f.o
      _OpenFile in gen-common.o
  "start", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture i386
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
makefile:375: recipe for target 'gen-sizes' failed
make[1]: *** [gen-sizes] Error 1
make[1]: Leaving directory '/private/var/folders/0q/r91r4tq92d94d0r0_kz2x4680000gr/T/nix-build-smlnj-110.79.drv-0/base/runtime/objs'
mk.x86-darwin:46: recipe for target 'all' failed
make: *** [all] Error 2
./config/install.sh: !!! Run-time system build failed for some reason.
builder for ‘/nix/store/cfq25rc0086csa7najp0jfi9zfnbkr7r-smlnj-110.79.drv’ failed with exit code 1
error: build of ‘/nix/store/cfq25rc0086csa7najp0jfi9zfnbkr7r-smlnj-110.79.drv’ failed
```

Best,
Sven

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16018
