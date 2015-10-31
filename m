From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC 7.10.3 (and later) don't compile on NixOS
Date: Sat, 31 Oct 2015 14:31:46 +0000
Message-ID: <10752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10752
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ghcHEAD` package is currently pinned at a commit from 2015-08-28. I attempted to update it to a commit dated 2015-10-30 using the below patch to nixpkgs commit `7eea66cabeaaefa0961cf38630a17aee0e2dd536`:

```
diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index fe0d0b3..96c5a0a 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -17,14 +17,14 @@ let
 in

 stdenv.mkDerivation rec {
-  version = "7.11.20150828";
+  version = "7.11.20151030";
   name = "ghc-${version}";
-  rev = "38c98e4f61a48084995a5347d76ddd024ce1a09c";
+  rev = "91c6b1f54aea658b0056caec45655475897f1972";

   src = fetchgit {
     url = "git://git.haskell.org/ghc.git";
     inherit rev;
-    sha256 = "0wnxrfzjpjcmsmd2i0zg30jg7zpw1rrfwz8r56g314l7xcns6yp1";
+    sha256 = "0p0jrj957s9cpffvpf7qwrvjc9b8i4k21baa9yj480wpwi7xy690";
   };

   postUnpack = ''
```

But with this and other more recent versions of GHC HEAD, I'm getting:

```
    Call hs_init_ghc() from your main() function to set these options.
"inplace/bin/ghc-stage1" -o utils/dll-split/dist-install/build/tmp/dll-split -hisuf dyn_hi -osuf  dyn_o -hcsuf dyn_hc -fPIC -dynamic  -H32m -O -Wall     -hide-all-packages -i -iutils/dll-split/. -iutils/dll-split/dist-install/build -iutils/dll-split/dist-install/build/autogen -Iutils/dll-split/dist-install/build -Iutils/dll-split/dist-install/build/autogen     -optP-include -optPutils/dll-split/dist-install/build/autogen/cabal_macros.h -package-id base-4.8.2.0 -package-id containers-0.5.6.2 -package-id filepath-1.4.0.0 -XHaskell2010  -no-user-package-db -rtsopts      -odir utils/dll-split/dist-install/build -hidir utils/dll-split/dist-install/build -stubdir utils/dll-split/dist-install/build   -optl-L'/tmp/nix-build-ghc-7.11.20151030.drv-0/ghc-91c6b1f/libraries/filepath/dist-install/build' -optl-L'/tmp/nix-build-ghc-7.11.20151030.drv-0/ghc-91c6b1f/libraries/containers/dist-install/build' -optl-L'/tmp/nix-build-ghc-7.11.20151030.drv-0/ghc-91c6b1f/libraries/deepseq/dist-install/build' -optl-L'/tmp/nix-build-ghc-7.11.20151030.drv-0/ghc-91c6b1f/libraries/array/dist-install/build' -optl-L'/tmp/nix-build-ghc-7.11.20151030.drv-0/ghc-91c6b1f/libraries/base/dist-install/build' -optl-L'/tmp/nix-build-ghc-7.11.20151030.drv-0/ghc-91c6b1f/libraries/integer-gmp/dist-install/build' -optl-L'/nix/store/i4g323b60pskbayk4awl3ffz8m365264-gmp-5.1.3/lib' -optl-L'/tmp/nix-build-ghc-7.11.20151030.drv-0/ghc-91c6b1f/libraries/ghc-prim/dist-install/build' -optl-L'/tmp/nix-build-ghc-7.11.20151030.drv-0/ghc-91c6b1f/rts/dist/build' -optl-lgmp -optl-lm -optl-lrt -optl-ldl -fPIC -dynamic  -H32m -O -Wall     -hide-all-packages -i -iutils/dll-split/. -iutils/dll-split/dist-install/build -iutils/dll-split/dist-install/build/autogen -Iutils/dll-split/dist-install/build -Iutils/dll-split/dist-install/build/autogen     -optP-include -optPutils/dll-split/dist-install/build/autogen/cabal_macros.h -package-id base-4.8.2.0 -package-id containers-0.5.6.2 -package-id filepath-1.4.0.0 -XHaskell2010  -no-user-package-db -rtsopts      -fno-use-rpaths -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../filepath-1.4.0.0' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../containers-0.5.6.2' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../deepseq-1.4.2.0' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../array-0.5.1.0' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../base-4.8.2.0' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../integer-gmp-1.0.0.0' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../ghc-prim-0.4.0.0' -optl-Wl,-rpath -optl-Wl,'$ORIGIN/../rts' -optl-Wl,-zorigin utils/dll-split/dist-install/build/Main.dyn_o    
/nix/store/kxf1p7l7lgm6j5mjzkiwcwzc98s9f1az-binutils-2.23.1/bin/ld: warning: libpthread.so.0, needed by /nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/lib/librt.so, not found (try using -rpath or -rpath-link)
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/lib/librt.so: undefined reference to `pthread_detach@GLIBC_2.2.5'
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/lib/librt.so: undefined reference to `pthread_attr_setstacksize@GLIBC_2.2.5'
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/lib/librt.so: undefined reference to `pthread_barrier_init@GLIBC_2.2.5'
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/lib/librt.so: undefined reference to `pthread_cancel@GLIBC_2.2.5'
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/lib/librt.so: undefined reference to `pthread_create@GLIBC_2.2.5'
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/lib/librt.so: undefined reference to `__shm_directory@GLIBC_PRIVATE'
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/lib/librt.so: undefined reference to `pthread_once@GLIBC_2.2.5'
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/lib/librt.so: undefined reference to `pthread_sigmask@GLIBC_2.2.5'
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/lib/librt.so: undefined reference to `pthread_barrier_wait@GLIBC_2.2.5'
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/lib/librt.so: undefined reference to `__pthread_unwind@GLIBC_PRIVATE'
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/lib/librt.so: undefined reference to `__pthread_get_minstack@GLIBC_PRIVATE'
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
utils/dll-split/ghc.mk:18: recipe for target 'utils/dll-split/dist-install/build/tmp/dll-split' failed
make[1]: *** [utils/dll-split/dist-install/build/tmp/dll-split] Error 1
Makefile:121: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/s3b14rbv6xvnj7l0nn8bpd675mqvmxxm-ghc-7.11.20151030.drv’ failed with exit code 2
error: build of ‘/nix/store/s3b14rbv6xvnj7l0nn8bpd675mqvmxxm-ghc-7.11.20151030.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

This happens when using the command

```
$ nix-shell --pure haskell.compiler.ghcHEAD -I nixpkgs=~/src/nixpkgs
```

Versions:

```
$ nix-shell --version
nix-shell (Nix) 1.10
$ nixos-version                                                                   
16.03pre70725.763ad33 (Emu)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10752
