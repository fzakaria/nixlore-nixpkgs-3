From: "rahulmutt" <rahulmutt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure on using haskell.compiler.ghcHEAD environment
Date: Thu, 31 Mar 2016 04:33:50 +0000
Message-ID: <14333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14333
X-GitHub-Login: rahulmutt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: 3.13.0-83-generic
- System: Ubuntu 14.04.4 LTS
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre79463.d88ae10
## Describe your issue here

I ran 'nix-shell --pure '<nixpkgs>' -A haskell.compiler.ghcHEAD' to set up the build environment, and then went through configurePhase and buildPhase in the shell.
### Expected result

Successful build.
### Actual result
```
"inplace/bin/ghc-stage1" -o utils/hsc2hs/dist-install/build/tmp/hsc2hs -hisuf dyn_hi -osuf  dyn_o -hcsuf dyn_hc -fPIC -dynamic  -O0 -H64m -Wall      -hide-all-packages -i -iutils/hsc2hs/. -iutils/hsc2hs/dist-install/build -iutils/hsc2hs/dist-install/build/autogen -Iutils/hsc2hs/dist-install/build -Iutils/hsc2hs/dist-install/build/autogen     -optP-include -optPutils/hsc2hs/dist-install/build/autogen/cabal_macros.h -package-id base-4.9.0.0 -package-id containers-0.5.7.1 -package-id directory-1.2.5.1 -package-id filepath-1.4.1.0 -package-id process-1.4.2.0 -XHaskell2010  -no-user-package-db -rtsopts      -Wnoncanonical-monad-instances  -odir utils/hsc2hs/dist-install/build -hidir utils/hsc2hs/dist-install/build -stubdir utils/hsc2hs/dist-install/build    -optl-L'/home/rahulmutt/Development/Haskell/ghc-build/libraries/process/dist-install/build' -optl-L'/home/rahulmutt/Development/Haskell/ghc-build/libraries/directory/dist-install/build' -optl-L'/home/rahulmutt/Development/Haskell/ghc-build/libraries/unix/dist-install/build' -optl-L'/home/rahulmutt/Development/Haskell/ghc-build/libraries/time/dist-install/build' -optl-L'/home/rahulmutt/Development/Haskell/ghc-build/libraries/filepath/dist-install/build' -optl-L'/home/rahulmutt/Development/Haskell/ghc-build/libraries/containers/dist-install/build' -optl-L'/home/rahulmutt/Development/Haskell/ghc-build/libraries/bytestring/dist-install/build' -optl-L'/home/rahulmutt/Development/Haskell/ghc-build/libraries/deepseq/dist-install/build' -optl-L'/home/rahulmutt/Development/Haskell/ghc-build/libraries/array/dist-install/build' -optl-L'/home/rahulmutt/Development/Haskell/ghc-build/libraries/base/dist-install/build' -optl-L'/home/rahulmutt/Development/Haskell/ghc-build/libraries/integer-gmp/dist-install/build' -optl-L'/nix/store/6f3nbgg28xxyq2mdzdxl0j06dry90sgl-gmp-5.1.3/lib' -optl-L'/home/rahulmutt/Development/Haskell/ghc-build/libraries/ghc-prim/dist-install/build' -optl-L'/home/rahulmutt/Development/Haskell/ghc-build/rts/dist/build' -optl-lrt -optl-lutil -optl-ldl -optl-lgmp -optl-lm -optl-lrt -optl-ldl -fPIC -dynamic  -O0 -H64m -Wall      -hide-all-packages -i -iutils/hsc2hs/. -iutils/hsc2hs/dist-install/build -iutils/hsc2hs/dist-install/build/autogen -Iutils/hsc2hs/dist-install/build -Iutils/hsc2hs/dist-install/build/autogen     -optP-include -optPutils/hsc2hs/dist-install/build/autogen/cabal_macros.h -package-id base-4.9.0.0 -package-id containers-0.5.7.1 -package-id directory-1.2.5.1 -package-id filepath-1.4.1.0 -package-id process-1.4.2.0 -XHaskell2010  -no-user-package-db -rtsopts      -Wnoncanonical-monad-instances  -fno-use-rpaths -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../process-1.4.2.0' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../directory-1.2.5.1' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../unix-2.7.2.0' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../time-1.6' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../filepath-1.4.1.0' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../containers-0.5.7.1' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../bytestring-0.10.7.0' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../deepseq-1.4.2.0' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../array-0.5.1.0' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../base-4.9.0.0' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../integer-gmp-1.0.0.1' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../ghc-prim-0.5.0.0' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../rts' -optl-Wl,-zorigin utils/hsc2hs/dist-install/build/Main.dyn_o utils/hsc2hs/dist-install/build/C.dyn_o utils/hsc2hs/dist-install/build/Common.dyn_o utils/hsc2hs/dist-install/build/CrossCodegen.dyn_o utils/hsc2hs/dist-install/build/DirectCodegen.dyn_o utils/hsc2hs/dist-install/build/Flags.dyn_o utils/hsc2hs/dist-install/build/HSCParser.dyn_o utils/hsc2hs/dist-install/build/UtilsCodegen.dyn_o utils/hsc2hs/dist-install/build/Paths_hsc2hs.dyn_o    
/nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/librt.so: undefined reference to `__pthread_barrier_init@GLIBC_PRIVATE'
/lib/x86_64-linux-gnu/libpthread.so.0: undefined reference to `__vdso_clock_gettime@GLIBC_PRIVATE'
/lib/x86_64-linux-gnu/libpthread.so.0: undefined reference to `h_errno@GLIBC_PRIVATE'
/nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/librt.so: undefined reference to `__shm_directory@GLIBC_PRIVATE'
/nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/librt.so: undefined reference to `__pthread_barrier_wait@GLIBC_PRIVATE'
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
utils/hsc2hs/ghc.mk:16: recipe for target 'utils/hsc2hs/dist-install/build/tmp/hsc2hs' failed
make[1]: *** [utils/hsc2hs/dist-install/build/tmp/hsc2hs] Error 1
Makefile:129: recipe for target 'all' failed
make: *** [all] Error 2
```
This is the last recipe run by make that failed. It was building for about an hour fine.

The main thing that stands out from this is that /lib/x86_64-linux-gnu/libpthread.so.0 is used instead of /nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/libpthread.so.0 (which I found using 'locate pthread'). I used --pure, how is the global library directory being leaked into the supposedly pure environment? I did run 'pathShebangs .' inside the root of the source tree before building.
### Steps to reproduce

It'll take an hour to reproduce - if necessary I'll post the steps later if needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14333
