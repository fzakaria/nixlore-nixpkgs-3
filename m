From: "katyo" <katyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compiling native gcc for AArch64 fails with "unable to emulate HF" error
Date: Sat, 03 Jun 2023 10:24:32 +0000
Message-ID: <35106.c1574844183@nixpkgs.nixlore.dev>
In-Reply-To: <35106@nixpkgs.nixlore.dev>
References: <35106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35106#issuecomment-1574844183
X-GitHub-Login: katyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello from 2023!
This issue still actual.
```
CC2 -fbuilding-libgcc -fno-stack-protector  -fPIC -I. -I. -I../.././gcc -I../../../gcc-13.1.0/libgcc -I../../../gcc-13.1.0/libgcc/. -I../../../gcc-13.1.0/libgcc/../gcc -I../../../gcc-13.1.0/libgcc/../include  -DHAVE_CC_TLS  -Wno-missing-prototypes -Wno-type-limits  -o fixunshfti.o -MT fixunshfti.o -MD -MP -MF fixunshfti.dep  -c ../../../gcc-13.1.0/libgcc/soft-fp/fixunshfti.c -fvisibility=hidden -DHIDE_EXPORTS
make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: extendbfsf2.o] Error 1
make[2]: *** Waiting for unfinished jobs....




In file included from ../../../gcc-13.1.0/libgcc/soft-fp/trunctfbf2.c:30:
../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
   62 | typedef float BFtype __attribute__ ((mode (BF)));
      | ^~~~~~~
In file included from ../../../gcc-13.1.0/libgcc/soft-fp/truncdfbf2.c:30:
../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
   62 | typedef float BFtype __attribute__ ((mode (BF)));
      | ^~~~~~~
make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: truncdfbf2.o] Error 1
make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: trunctfbf2.o] Error 1
In file included from ../../../gcc-13.1.0/libgcc/soft-fp/truncsfbf2.c:30:
../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
   62 | typedef float BFtype __attribute__ ((mode (BF)));
      | ^~~~~~~
make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: truncsfbf2.o] Error 1
In file included from ../../../gcc-13.1.0/libgcc/soft-fp/trunchfbf2.c:30:
../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
   62 | typedef float BFtype __attribute__ ((mode (BF)));
      | ^~~~~~~
make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: trunchfbf2.o] Error 1
make[2]: Leaving directory '/build/build/aarch64-unknown-linux-gnu/libgcc'
make[1]: *** [Makefile:14026: all-target-libgcc] Error 2
make[1]: Leaving directory '/build/build'
make: *** [Makefile:1040: all] Error 2
error: build of '/nix/store/dc7a4ma9dypwy6swazbflyfmbwipgyvv-gcc-aarch64-unknown-linux-gnu-13.1.0.drv' on 'ssh://builder' failed: builder for '/nix/store/dc7a4ma9dypwy6swazbflyfmbwipgyvv-gcc-aarch64-unknown-linux-gnu-13.1.0.drv' failed with exit code 2;
       last 10 log lines:
       > make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: truncsfbf2.o] Error 1
       > In file included from ../../../gcc-13.1.0/libgcc/soft-fp/trunchfbf2.c:30:
       > ../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
       >    62 | typedef float BFtype __attribute__ ((mode (BF)));
       >       | ^~~~~~~
       > make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: trunchfbf2.o] Error 1
       > make[2]: Leaving directory '/build/build/aarch64-unknown-linux-gnu/libgcc'
       > make[1]: *** [Makefile:14026: all-target-libgcc] Error 2
       > make[1]: Leaving directory '/build/build'
       > make: *** [Makefile:1040: all] Error 2
       For full logs, run 'nix log /nix/store/dc7a4ma9dypwy6swazbflyfmbwipgyvv-gcc-aarch64-unknown-linux-gnu-13.1.0.drv'.
error: builder for '/nix/store/dc7a4ma9dypwy6swazbflyfmbwipgyvv-gcc-aarch64-unknown-linux-gnu-13.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: truncsfbf2.o] Error 1
       > In file included from ../../../gcc-13.1.0/libgcc/soft-fp/trunchfbf2.c:30:
       > ../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
       >    62 | typedef float BFtype __attribute__ ((mode (BF)));
       >       | ^~~~~~~
       > make[2]: *** [../../../gcc-13.1.0/libgcc/shared-object.mk:14: trunchfbf2.o] Error 1
       > make[2]: Leaving directory '/build/build/aarch64-unknown-linux-gnu/libgcc'
       > make[1]: *** [Makefile:14026: all-target-libgcc] Error 2
       > make[1]: Leaving directory '/build/build'
       > make: *** [Makefile:1040: all] Error 2
       For full logs, run 'nix log /nix/store/dc7a4ma9dypwy6swazbflyfmbwipgyvv-gcc-aarch64-unknown-linux-gnu-13.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/qln5zhd2qcbzlpwr9jbgbpgw9p59sx7r-gcc-wrapper-13.1.0.drv' failed to build
```
