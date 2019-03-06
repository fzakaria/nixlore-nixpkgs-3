From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross Compiling Haskell to Windows
Date: Wed, 06 Mar 2019 22:00:34 +0000
Message-ID: <36200.c470294620@nixpkgs.nixlore.dev>
In-Reply-To: <36200@nixpkgs.nixlore.dev>
References: <36200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36200#issuecomment-470294620
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JFTR, this currently (b1f767ef90233fb2157113655a1180e090efdb65) fails building GHC, after running for quite some time:
```
"inplace/bin/ghc-stage1" -optc-fno-stack-protector -optc-Wall -optc-Wall -optc-Wextra -optc-Wstrict-prototypes -optc-Wmissing-prototypes -optc-Wmissing-declarations -optc-Winline -optc-Waggregate-return -optc-Wpointer-arith -optc-Wmissing-noreturn -optc-Wnested-externs -optc-Wredundant-decls -optc-Wundef -optc-Iincludes -optc-Iincludes/dist -optc-Iincludes/dist-derivedconstants/header -optc-Iincludes/dist-ghcconstants/header -optc-Irts -optc-Irts/dist/build -optc-DCOMPILING_RTS -optc-DFS_NAMESPACE=rts -optc-fno-strict-aliasing -optc-fno-common -optc-Irts/dist/build/./autogen -optc-Werror=unused-but-set-variable -optc-Wno-error=inline -optc-O2 -optc-fomit-frame-pointer -optc-g -optc-DRtsWay=\"rts_thr_p\" -optc-DWINVER=0x06000100 -static -prof -eventlog -optc-DTHREADED_RTS  -O -H64m -Wall   -Iincludes -Iincludes/dist -Iincludes/dist-derivedconstants/header -Iincludes/dist-ghcconstants/header -Irts -Irts/dist/build -DCOMPILING_RTS -DFS_NAMESPACE=rts -this-unit-id rts -dcmm-lint      -i -irts -irts/dist/build -Irts/dist/build -irts/dist/build/./autogen -Irts/dist/build/./autogen            -O2 -fPIC -Wcpp-undef    -Wnoncanonical-monad-instances  -c rts/sm/GC.c -o rts/dist/build/sm/GC.thr_p_o

<no location info>: error:
    Warning: Couldn't figure out LLVM version!
             Make sure you have installed LLVM 6.0

<no location info>: error:
    Warning: Couldn't figure out LLVM version!
             Make sure you have installed LLVM 6.0
ghc-stage1: could not execute: opt
make[1]: *** [libraries/ghc-prim/ghc.mk:4: libraries/ghc-prim/dist-install/build/GHC/Types.o] Error 1
make[1]: *** Waiting for unfinished jobs....
ghc-stage1: could not execute: opt
make[1]: *** [libraries/ghc-prim/ghc.mk:4: libraries/ghc-prim/dist-install/build/GHC/Types.p_o] Error 1
make: *** [Makefile:127: all] Error 2
builder for '/nix/store/1grlmks733ryhm1ffkf360v11v0bzx05-i686-pc-mingw32-ghc-8.6.4.drv' failed with exit code 2
cannot build derivation '/nix/store/g8qnhgzw8x6gflnzyiljf24vdyg7dfrk-tttool-1.8-i686-pc-mingw32.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g8qnhgzw8x6gflnzyiljf24vdyg7dfrk-tttool-1.8-i686-pc-mingw32.drv' failed
```
