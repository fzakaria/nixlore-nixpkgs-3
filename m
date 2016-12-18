From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] top-level: Properly treat cc wrappers, and get rid of some `*Cross` drvs
Date: Sun, 18 Dec 2016 20:13:27 +0000
Message-ID: <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268/commits/33a00cfa6806d98404d61a78aaa8faa8941b8838
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the wrapper script changes, see the big comment at the top of
`pkgs/top-level/build-wrappers.nix`, which explains that file's
motivation. Most of the churn in this commit is because those wrappers are
now only available in `buildPackages`.

As to the removal of the `*Cross` derivations, the basic idea is further
utilizing proper bootstrapping stages. We can simply always pass
`crossSystem` or `stdenv.cross or null` and rely on those expressions being
null for native packages. Furthermore, we have enough bootstrapping stages
so that every variant of a package we need can be found in some current or
previous stage. Essentially, the `*Cross` derivations were a poor attempt
at squashing multiple stages together.

gccCross* alone among the *Cross derivations remains for now to be dealt
with in a later commit. Also, the unwrapped GCCs should not be passed a
libc even when cross compiling. That too remains to be dealt with.
---
 pkgs/build-support/build-fhs-userenv/env.nix |   4 +-
 pkgs/development/compilers/go/1.4.nix        |   6 +-
 pkgs/development/haskell-modules/default.nix |   3 +-
 pkgs/stdenv/adapters.nix                     |   4 +
 pkgs/stdenv/cross/default.nix                |   4 +-
 pkgs/stdenv/darwin/default.nix               |   5 +-
 pkgs/stdenv/linux/default.nix                |   8 +-
 pkgs/stdenv/linux/make-bootstrap-tools.nix   |  16 +-
 pkgs/stdenv/nix/default.nix                  |   4 +-
 pkgs/top-level/all-packages.nix              | 386 ++++++++-----------
 pkgs/top-level/build-wrappers.nix            | 113 ++++++
 pkgs/top-level/python-packages.nix           |  14 +-
 pkgs/top-level/splice.nix                    |   2 +-
 pkgs/top-level/stage.nix                     |  13 +
 14 files changed, 334 insertions(+), 248 deletions(-)
 create mode 100644 pkgs/top-level/build-wrappers.nix

diff --git a/pkgs/build-support/build-fhs-userenv/env.nix b/pkgs/build-support/build-fhs-userenv/env.nix
index 8bc34d672c96..24f49e304d16 100644
--- a/pkgs/build-support/build-fhs-userenv/env.nix
+++ b/pkgs/build-support/build-fhs-userenv/env.nix
@@ -37,13 +37,13 @@ let
   # base packages of the chroot
   # these match the host's architecture, glibc_multi is used for multilib
   # builds.
-  basePkgs = with pkgs;
+  basePkgs = with (pkgs.buildPackages // pkgs);
     [ (if isMultiBuild then glibc_multi else glibc)
       (toString gcc.cc.lib) bashInteractive coreutils less shadow su
       gawk diffutils findutils gnused gnugrep
       gnutar gzip bzip2 xz glibcLocales
     ];
-  baseMultiPkgs = with pkgsi686Linux;
+  baseMultiPkgs = with (pkgsi686Linux.buildPackages // pkgsi686Linux);
     [ (toString gcc.cc.lib)
     ];
 
diff --git a/pkgs/development/compilers/go/1.4.nix b/pkgs/development/compilers/go/1.4.nix
index b703a92f3ea5..2b10abd0f81e 100644
--- a/pkgs/development/compilers/go/1.4.nix
+++ b/pkgs/development/compilers/go/1.4.nix
@@ -1,12 +1,8 @@
-{ stdenv, lib, fetchurl, tzdata, iana_etc, libcCross
+{ stdenv, lib, fetchurl, tzdata, iana_etc, libc
 , pkgconfig
 , pcre
 , Security }:
 
-let
-  libc = if stdenv ? "cross" then libcCross else stdenv.cc.libc;
-in
-
 stdenv.mkDerivation rec {
   name = "go-${version}";
   version = "1.4-bootstrap-20161024";
diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index b42f94a36352..0875ffebb692 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -78,7 +78,8 @@ let
       };
 
     in
-      import ./hackage-packages.nix { inherit pkgs stdenv callPackage; } self // {
+      # TODO(@Ericson2314) think harder about build-time dependencies
+      import ./hackage-packages.nix { inherit stdenv callPackage; pkgs = pkgs.buildPackages // pkgs;  } self // {
 
         inherit mkDerivation callPackage;
 
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 3ffe1ab15d9b..65a0bf98456c 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -58,6 +58,10 @@ rec {
   # builds.
   makeStdenvCross = stdenv: cross: binutilsCross: gccCross: stdenv // {
 
+    # Overrides are surely not valid as packages built with this run on a
+    # different platform.
+    overrides = _: _: {};
+
     mkDerivation =
       { name ? "", buildInputs ? [], nativeBuildInputs ? []
       , propagatedBuildInputs ? [], propagatedNativeBuildInputs ? []
diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index e322d4655201..c017908ce204 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -21,9 +21,7 @@ in bootStages ++ [
     selfBuild = false;
     # It's OK to change the built-time dependencies
     allowCustomOverrides = true;
-    stdenv = vanillaPackages.stdenv // {
-      overrides = _: _: {};
-    };
+    inherit (vanillaPackages) stdenv;
   })
 
   # Run Packages
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index e647c81890e1..658d12f692c3 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -253,7 +253,7 @@ in rec {
     inherit
       gnumake gzip gnused bzip2 gawk ed xz patch bash
       libcxxabi libcxx ncurses libffi zlib icu llvm gmp pcre gnugrep
-      coreutils findutils diffutils patchutils binutils binutils-raw;
+      coreutils findutils diffutils patchutils;
 
     llvmPackages = super.llvmPackages // {
       inherit (llvmPackages) llvm clang-unwrapped;
@@ -262,6 +262,9 @@ in rec {
     darwin = super.darwin // {
       inherit (darwin) dyld Libsystem cctools libiconv;
     };
+  } // lib.optionalAttrs (super.targetPlatform == localSystem) {
+    # Need to get rid of these when cross-compiling.
+    inherit binutils binutils-raw;
   };
 
   stdenvDarwin = prevStage: let pkgs = prevStage; in import ../generic rec {
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index fe685a1e77ce..7259a32f2d19 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -232,7 +232,8 @@ in
       # other purposes (binutils and top-level pkgs) too.
       inherit (prevStage) gettext gnum4 bison gmp perl glibc zlib linuxHeaders;
 
-      gcc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
+      # Can't be called plain `gcc` or will be clobbered by build wrappers
+      gcc' = lib.makeOverridable (import ../../build-support/cc-wrapper) {
         nativeTools = false;
         nativeLibc = false;
         isGNU = true;
@@ -277,7 +278,7 @@ in
         # Many tarballs come with obsolete config.sub/config.guess that don't recognize aarch64.
         lib.optional (system == "aarch64-linux") prevStage.updateAutotoolsGnuConfigScriptsHook;
 
-      cc = prevStage.gcc;
+      cc = prevStage.gcc';
 
       shell = cc.shell;
 
@@ -298,9 +299,8 @@ in
         */
 
       overrides = self: super: {
-        gcc = cc;
-
         inherit (prevStage)
+          gcc-unwrapped
           gzip bzip2 xz bash binutils coreutils diffutils findutils gawk
           glibc gnumake gnused gnutar gnugrep gnupatch patchelf
           attr acl paxctl zlib pcre;
diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 42015a79a3e0..7caf5e1984a2 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -94,12 +94,12 @@ rec {
         cp -d ${gnugrep.pcre.out}/lib/libpcre*.so* $out/lib # needed by grep
 
         # Copy what we need of GCC.
-        cp -d ${gcc.cc.out}/bin/gcc $out/bin
-        cp -d ${gcc.cc.out}/bin/cpp $out/bin
-        cp -d ${gcc.cc.out}/bin/g++ $out/bin
-        cp -d ${gcc.cc.lib}/lib*/libgcc_s.so* $out/lib
-        cp -d ${gcc.cc.lib}/lib*/libstdc++.so* $out/lib
-        cp -rd ${gcc.cc.out}/lib/gcc $out/lib
+        cp -d ${gcc-unwrapped.out}/bin/gcc $out/bin
+        cp -d ${gcc-unwrapped.out}/bin/cpp $out/bin
+        cp -d ${gcc-unwrapped.out}/bin/g++ $out/bin
+        cp -d ${gcc-unwrapped.lib}/lib*/libgcc_s.so* $out/lib
+        cp -d ${gcc-unwrapped.lib}/lib*/libstdc++.so* $out/lib
+        cp -rd ${gcc-unwrapped.out}/lib/gcc $out/lib
         chmod -R u+w $out/lib
         rm -f $out/lib/gcc/*/*/include*/linux
         rm -f $out/lib/gcc/*/*/include*/sound
@@ -107,11 +107,11 @@ rec {
         rm -f $out/lib/gcc/*/*/include-fixed/asm
         rm -rf $out/lib/gcc/*/*/plugin
         #rm -f $out/lib/gcc/*/*/*.a
-        cp -rd ${gcc.cc.out}/libexec/* $out/libexec
+        cp -rd ${gcc-unwrapped.out}/libexec/* $out/libexec
         chmod -R u+w $out/libexec
         rm -rf $out/libexec/gcc/*/*/plugin
         mkdir $out/include
-        cp -rd ${gcc.cc.out}/include/c++ $out/include
+        cp -rd ${gcc-unwrapped.out}/include/c++ $out/include
         chmod -R u+w $out/include
         rm -rf $out/include/c++/*/ext/pb_ds
         rm -rf $out/include/c++/*/ext/parallel
diff --git a/pkgs/stdenv/nix/default.nix b/pkgs/stdenv/nix/default.nix
index 9aece3ce829d..dc64028559fb 100644
--- a/pkgs/stdenv/nix/default.nix
+++ b/pkgs/stdenv/nix/default.nix
@@ -43,10 +43,12 @@ bootStages ++ [
 
       overrides = self: super: {
         inherit cc;
-        inherit (cc) binutils;
         inherit (prevStage)
           gzip bzip2 xz bash coreutils diffutils findutils gawk
           gnumake gnused gnutar gnugrep gnupatch perl;
+      } // lib.optionalAttrs (super.targetPlatform == localSystem) {
+        # Need to get rid of these when cross-compiling.
+        inherit (prevStage) binutils;
       };
     };
   })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8bf478687790..7cec011ce1ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1908,7 +1908,7 @@ with pkgs;
   gmvault = callPackage ../tools/networking/gmvault { };
 
   gnaural = callPackage ../applications/audio/gnaural {
-    stdenv = overrideCC stdenv gcc49;
+    stdenv = overrideCC stdenv buildPackages.gcc49;
   };
 
   gnome15 = callPackage ../applications/misc/gnome15 {
@@ -2178,7 +2178,7 @@ with pkgs;
   });
 
   hdf5-fortran = appendToName "fortran" (hdf5.override {
-    inherit gfortran;
+    inherit (buildPackages) gfortran;
   });
 
   hecate = callPackage ../applications/editors/hecate { };
@@ -2365,7 +2365,7 @@ with pkgs;
   jnettop = callPackage ../tools/networking/jnettop { };
 
   john = callPackage ../tools/security/john {
-    gcc = gcc49; # doesn't build with gcc5
+    gcc = buildPackages.gcc49; # doesn't build with gcc5
   };
 
   journalbeat = callPackage ../tools/system/journalbeat { };
@@ -4493,7 +4493,7 @@ with pkgs;
           };
         };
       in
-        pkgsCross.gccCrossStageStatic;
+        pkgsCross.buildPackages.gccCrossStageStatic;
   };
 
   xclip = callPackage ../tools/misc/xclip { };
@@ -4673,11 +4673,11 @@ with pkgs;
   avra = callPackage ../development/compilers/avra { };
 
   avian = callPackage ../development/compilers/avian {
-    stdenv = overrideCC stdenv gcc49;
+    stdenv = overrideCC stdenv buildPackages.gcc49;
   };
 
   bigloo = callPackage ../development/compilers/bigloo {
-    stdenv = overrideCC stdenv gcc49;
+    stdenv = overrideCC stdenv buildPackages.gcc49;
   };
 
   boo = callPackage ../development/compilers/boo {
@@ -4707,8 +4707,6 @@ with pkgs;
   clang_39 = llvmPackages_39.clang;
   clang_38 = llvmPackages_38.clang;
   clang_37 = llvmPackages_37.clang;
-  clang_35 = wrapCC llvmPackages_35.clang;
-  clang_34 = wrapCC llvmPackages_34.clang;
 
   clang-tools = callPackage ../development/tools/clang-tools { };
 
@@ -4771,8 +4769,7 @@ with pkgs;
 
   gambit = callPackage ../development/compilers/gambit { };
 
-  gcc = gcc5;
-  gcc-unwrapped = gcc.cc;
+  gcc-unwrapped = gcc5-unwrapped;
 
   wrapCCMulti = cc:
     if system == "x86_64-linux" then lowPrio (
@@ -4780,66 +4777,36 @@ with pkgs;
         extraBuildCommands = ''
           echo "dontMoveLib64=1" >> $out/nix-support/setup-hook
         '';
-      in wrapCCWith (callPackage ../build-support/cc-wrapper) glibc_multi extraBuildCommands (cc.cc.override {
-        stdenv = overrideCC stdenv (wrapCCWith (callPackage ../build-support/cc-wrapper) glibc_multi "" cc.cc);
+      in buildPackages.wrapCCWith (callPackage ../build-support/cc-wrapper) glibc_multi extraBuildCommands (cc.override {
+        stdenv = overrideCC stdenv (buildPackages.wrapCCWith (callPackage ../build-support/cc-wrapper) glibc_multi "" cc);
         profiledCompiler = false;
         enableMultilib = true;
       }))
     else throw "Multilib ${cc.name} not supported on ‘${system}’";
 
-  gcc_multi = wrapCCMulti gcc;
+  gcc_multi = wrapCCMulti gcc-unwrapped;
 
-  gcc_debug = lowPrio (wrapCC (gcc.cc.override {
+  gcc_debug-unwrapped = lowPrio (gcc-unwrapped.override {
     stripped = false;
-  }));
+  });
 
   gccApple = throw "gccApple is no longer supported";
 
-  gccCrossStageStatic = assert targetPlatform != buildPlatform; let
-    libcCross1 =
-      if stdenv.cross.libc == "msvcrt" then windows.mingw_w64_headers
-      else if stdenv.cross.libc == "libSystem" then darwin.xcode
-      else null;
-    in wrapGCCCross {
-      gcc = forcedNativePackages.gcc.cc.override {
-        cross = targetPlatform;
-        crossStageStatic = true;
-        langCC = false;
-        libcCross = libcCross1;
-        enableShared = false;
-        # Why is this needed?
-        inherit (forcedNativePackages) binutilsCross;
-      };
-      libc = libcCross1;
-      binutils = binutilsCross;
-      cross = targetPlatform;
-  };
-
-  # Only needed for mingw builds
-  gccCrossMingw2 = assert targetPlatform != buildPlatform; wrapGCCCross {
-    gcc = gccCrossStageStatic.gcc;
-    libc = windows.mingw_headers2;
-    binutils = binutilsCross;
-    cross = targetPlatform;
+  gccCrossStageStatic-unwrapped = assert targetPlatform != buildPlatform; gcc-unwrapped.override {
+    crossStageStatic = true;
+    langCC = false;
+    libcCross = libcTarget;
+    enableShared = false;
   };
 
-  gccCrossStageFinal = assert targetPlatform != buildPlatform; wrapGCCCross {
-    gcc = forcedNativePackages.gcc.cc.override {
-      cross = targetPlatform;
-      crossStageStatic = false;
-
-      # XXX: We have troubles cross-compiling libstdc++ on MinGW (see
-      # <http://hydra.nixos.org/build/4268232>), so don't even try.
-      langCC = targetPlatform.config != "i686-pc-mingw32";
-      # Why is this needed?
-      inherit (forcedNativePackages) binutilsCross;
-    };
-    libc = libcCross;
-    binutils = binutilsCross;
-    cross = targetPlatform;
+  gccCrossStageFinal-unwrapped = assert targetPlatform != buildPlatform; gcc-unwrapped.override {
+    crossStageStatic = false;
+    # XXX: We have troubles cross-compiling libstdc++ on MinGW (see
+    # <http://hydra.nixos.org/build/4268232>), so don't even try.
+    langCC = targetPlatform.config != "i686-pc-mingw32";
   };
 
-  gcc45 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/4.5 {
+  gcc45-unwrapped = lowPrio (callPackage ../development/compilers/gcc/4.5 {
     inherit noSysDirs;
     texinfo = texinfo4;
 
@@ -4850,31 +4817,29 @@ with pkgs;
     # http://gcc.gnu.org/bugzilla/show_bug.cgi?id=43944
     profiledCompiler = !stdenv.isArm;
 
-    # When building `gcc.crossDrv' (a "Canadian cross", with host == target
-    # and host != build), `cross' must be null but the cross-libc must still
-    # be passed.
-    cross = null;
-    libcCross = if targetPlatform != buildPlatform then libcCross else null;
-  }));
+    # `cross` is the target platform if it differs from the host platform
+    cross = if targetPlatform != hostPlatform then targetPlatform else null;
+    libcCross = if targetPlatform != buildPlatform then libc else null;
+    binutilsCross = binutils;
+  });
 
-  gcc48 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/4.8 {
+  gcc48-unwrapped = lowPrio (callPackage ../development/compilers/gcc/4.8 {
     inherit noSysDirs;
 
     # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
     profiledCompiler = with stdenv; (!isSunOS && !isDarwin && (isi686 || isx86_64));
 
-    # When building `gcc.crossDrv' (a "Canadian cross", with host == target
-    # and host != build), `cross' must be null but the cross-libc must still
-    # be passed.
-    cross = null;
-    libcCross = if targetPlatform != buildPlatform then libcCross else null;
+    # `cross` is the target platform if it differs from the host platform
+    cross = if targetPlatform != hostPlatform then targetPlatform else null;
+    libcCross = if targetPlatform != buildPlatform then libc else null;
+    binutilsCross = binutils;
 
     isl = if !stdenv.isDarwin then isl_0_14 else null;
     cloog = if !stdenv.isDarwin then cloog else null;
     texinfo = texinfo5; # doesn't validate since 6.1 -> 6.3 bump
-  }));
+  });
 
-  gcc49 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/4.9 {
+  gcc49-unwrapped = lowPrio (callPackage ../development/compilers/gcc/4.9 {
     inherit noSysDirs;
 
     # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
@@ -4889,77 +4854,75 @@ with pkgs;
     isl = if !stdenv.isDarwin then isl_0_11 else null;
 
     cloog = if !stdenv.isDarwin then cloog_0_18_0 else null;
-  }));
+  });
 
-  gcc5 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/5 {
+  gcc5-unwrapped = lowPrio (callPackage ../development/compilers/gcc/5 {
     inherit noSysDirs;
 
     # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
     profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
 
-    # When building `gcc.crossDrv' (a "Canadian cross", with host == target
-    # and host != build), `cross' must be null but the cross-libc must still
-    # be passed.
-    cross = null;
-    libcCross = if targetPlatform != buildPlatform then libcCross else null;
+    # `cross` is the target platform if it differs from the host platform
+    cross = if targetPlatform != hostPlatform then targetPlatform else null;
+    libcCross = if targetPlatform != buildPlatform then libc else null;
+    binutilsCross = binutils;
 
     isl = if !stdenv.isDarwin then isl_0_14 else null;
-  }));
+  });
 
-  gcc6 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/6 {
+  gcc6-unwrapped = lowPrio (callPackage ../development/compilers/gcc/6 {
     inherit noSysDirs;
 
     # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
     profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
 
-    # When building `gcc.crossDrv' (a "Canadian cross", with host == target
-    # and host != build), `cross' must be null but the cross-libc must still
-    # be passed.
-    cross = null;
-    libcCross = if targetPlatform != buildPlatform then libcCross else null;
+    # `cross` is the target platform if it differs from the host platform
+    cross = if targetPlatform != hostPlatform then targetPlatform else null;
+    libcCross = if targetPlatform != buildPlatform then libc else null;
+    binutilsCross = binutils;
 
     isl = if !stdenv.isDarwin then isl_0_14 else null;
-  }));
+  });
 
-  gfortran = if !stdenv.isDarwin then gfortran5
+  gfortran = if !stdenv.isDarwin then buildPackages.gfortran5
              else callPackage ../development/compilers/gcc/gfortran-darwin.nix {
     inherit (darwin) Libsystem;
   };
 
-  gfortran48 = wrapCC (gcc48.cc.override {
+  gfortran48-unwrapped = gcc48-unwrapped.override {
     name = "gfortran";
     langFortran = true;
     langCC = false;
     langC = false;
     profiledCompiler = false;
-  });
+  };
 
-  gfortran49 = wrapCC (gcc49.cc.override {
+  gfortran49-unwrapped = gcc49-unwrapped.override {
     name = "gfortran";
     langFortran = true;
     langCC = false;
     langC = false;
     profiledCompiler = false;
-  });
+  };
 
-  gfortran5 = wrapCC (gcc5.cc.override {
+  gfortran5-unwrapped = gcc5-unwrapped.override {
     name = "gfortran";
     langFortran = true;
     langCC = false;
     langC = false;
     profiledCompiler = false;
-  });
+  };
 
-  gfortran6 = wrapCC (gcc6.cc.override {
+  gfortran6-unwrapped = gcc6-unwrapped.override {
     name = "gfortran";
     langFortran = true;
     langCC = false;
     langC = false;
     profiledCompiler = false;
-  });
+  };
 
-  gcj = gcj49;
-  gcj49 = wrapCC (gcc49.cc.override {
+  gcj-unwrapped = gcj49-unwrapped;
+  gcj49-unwrapped = gcc49-unwrapped.override {
     name = "gcj";
     langJava = true;
     langFortran = false;
@@ -4968,38 +4931,38 @@ with pkgs;
     profiledCompiler = false;
     inherit zip unzip zlib boehmgc gettext pkgconfig perl;
     inherit (gnome2) libart_lgpl;
-  });
+  };
 
-  gnat = gnat45; # failed to make 4.6 or 4.8 build
+  gnat-unwrapped = gnat45-unwrapped; # failed to make 4.6 or 4.8 build
 
-  gnat45 = wrapCC (gcc45.cc.override {
+  gnat45-unwrapped = gcc45-unwrapped.override {
     name = "gnat";
     langCC = false;
     langC = true;
     langAda = true;
     profiledCompiler = false;
-    inherit gnatboot;
+    inherit (buildPackages) gnatboot;
     # We can't use the ppl stuff, because we would have
     # libstdc++ problems.
     cloogppl = null;
     ppl = null;
-  });
+  };
 
-  gnatboot = wrapGCC-old (callPackage ../development/compilers/gnatboot {});
+  gnatboot-unwrapped = callPackage ../development/compilers/gnatboot {};
 
   gnu-smalltalk = callPackage ../development/compilers/gnu-smalltalk {
     emacsSupport = config.emacsSupport or false;
   };
 
-  gccgo = gccgo49;
+  gccgo-unwrapped = gccgo49-unwrapped;
 
-  gccgo49 = wrapCC (gcc49.cc.override {
+  gccgo49-unwrapped = gcc49-unwrapped.override {
     name = "gccgo49";
     langCC = true; #required for go.
     langC = true;
     langGo = true;
     profiledCompiler = false;
-  });
+  };
 
   ghdl_mcode = callPackage_i686 ../development/compilers/ghdl {
     flavour = "mcode";
@@ -5363,7 +5326,7 @@ with pkgs;
   opam = callPackage ../development/tools/ocaml/opam { };
 
   picat = callPackage ../development/compilers/picat {
-    stdenv = overrideCC stdenv gcc49;
+    stdenv = overrideCC stdenv buildPackages.gcc49;
   };
 
   ponyc = callPackage ../development/compilers/ponyc {
@@ -5496,39 +5459,6 @@ with pkgs;
 
   wla-dx = callPackage ../development/compilers/wla-dx { };
 
-  wrapCCWith = ccWrapper: libc: extraBuildCommands: baseCC: ccWrapper {
-    nativeTools = stdenv.cc.nativeTools or false;
-    nativeLibc = stdenv.cc.nativeLibc or false;
-    nativePrefix = stdenv.cc.nativePrefix or "";
-    cc = baseCC;
-    dyld = if stdenv.isDarwin then darwin.dyld else null;
-    isGNU = baseCC.isGNU or false;
-    isClang = baseCC.isClang or false;
-    inherit libc extraBuildCommands;
-  };
-
-  ccWrapperFun = callPackage ../build-support/cc-wrapper;
-
-  wrapCC = wrapCCWith ccWrapperFun stdenv.cc.libc "";
-  # legacy version, used for gnat bootstrapping
-  wrapGCC-old = baseGCC: callPackage ../build-support/gcc-wrapper-old {
-    nativeTools = stdenv.cc.nativeTools or false;
-    nativeLibc = stdenv.cc.nativeLibc or false;
-    nativePrefix = stdenv.cc.nativePrefix or "";
-    gcc = baseGCC;
-    libc = glibc;
-  };
-
-  wrapGCCCross =
-    {gcc, libc, binutils, cross, shell ? "", name ? "gcc-cross-wrapper"}:
-
-    forcedNativePackages.callPackage ../build-support/gcc-cross-wrapper {
-      nativeTools = false;
-      nativeLibc = false;
-      noLibc = (libc == null);
-      inherit gcc binutils libc shell name cross;
-    };
-
   # prolog
   yap = callPackage ../development/compilers/yap { };
 
@@ -6084,7 +6014,7 @@ with pkgs;
   avrdude = callPackage ../development/tools/misc/avrdude { };
 
   avarice = callPackage ../development/tools/misc/avarice {
-    gcc = gcc49;
+    gcc = buildPackages.gcc49;
   };
 
   babeltrace = callPackage ../development/tools/misc/babeltrace { };
@@ -6097,22 +6027,25 @@ with pkgs;
 
   bin_replace_string = callPackage ../development/tools/misc/bin_replace_string { };
 
-  binutils = if stdenv.isDarwin then darwin.binutils else binutils-raw;
+  binutils =
+    if stdenv.isDarwin
+    then
+      if stdenv ? cross
+      then darwin.cctools_cross
+      else darwin.binutils
+    else binutils-raw;
 
-  binutils-raw = callPackage ../development/tools/misc/binutils { inherit noSysDirs; };
+  binutils-raw = callPackage ../development/tools/misc/binutils {
+    cross = stdenv.cross or null;
+    inherit noSysDirs;
+  };
 
   binutils_nogold = lowPrio (callPackage ../development/tools/misc/binutils {
+    cross = stdenv.cross or null;
     inherit noSysDirs;
     gold = false;
   });
 
-  binutilsCross = assert targetPlatform != buildPlatform; lowPrio (
-    if targetPlatform.libc == "libSystem" then darwin.cctools_cross
-    else forcedNativePackages.binutils.override {
-      noSysDirs = true;
-      cross = targetPlatform;
-    });
-
   bison2 = callPackage ../development/tools/parsing/bison/2.x.nix { };
   bison3 = callPackage ../development/tools/parsing/bison/3.x.nix { };
   bison = bison3;
@@ -6173,7 +6106,7 @@ with pkgs;
   # You can use a different directory, but whichever directory you choose
   # should be owned by user root, group nixbld with permissions 0770.
   ccacheWrapper = makeOverridable ({ extraConfig ? "" }:
-     wrapCC (ccache.links extraConfig)) {};
+     buildPackages.wrapCC (ccache.links extraConfig)) {};
   ccacheStdenv = lowPrio (overrideCC stdenv ccacheWrapper);
 
   cccc = callPackage ../development/tools/analysis/cccc { };
@@ -6290,13 +6223,13 @@ with pkgs;
   #     };
   #
   distccWrapper = makeOverridable ({ extraConfig ? "" }:
-     wrapCC (distcc.links extraConfig)) {};
+     buildPackages.wrapCC (distcc.links extraConfig)) {};
   distccStdenv = lowPrio (overrideCC stdenv distccWrapper);
 
   distccMasquerade = if stdenv.isDarwin
     then null
     else callPackage ../development/tools/misc/distcc/masq.nix {
-      gccRaw = gcc.cc;
+      gccRaw = gcc-unwrapped;
       binutils = binutils;
     };
 
@@ -6755,14 +6688,11 @@ with pkgs;
     guile = null;
     hurd = gnu.hurdCross;
     inherit (gnu) mig;
+    target = if targetPlatform != buildPlatform then targetPlatform else null;
   };
 
   gdbGuile = lowPrio (gdb.override { inherit guile; });
 
-  gdbCross = lowPrio (callPackage ../development/tools/misc/gdb {
-    target = if targetPlatform != buildPlatform then targetPlatform else null;
-  });
-
   gdb-multitarget = lowPrio (gdb.override { multitarget = true; });
 
   valgrind = callPackage ../development/tools/analysis/valgrind { };
@@ -6814,7 +6744,7 @@ with pkgs;
 
   aalib = callPackage ../development/libraries/aalib { };
 
-  accelio = callPackage ../development/libraries/accelio { stdenv = overrideCC stdenv gcc5; };
+  accelio = callPackage ../development/libraries/accelio { stdenv = overrideCC stdenv buildPackages.gcc5; };
 
   accountsservice = callPackage ../development/libraries/accountsservice { };
 
@@ -6969,8 +6899,8 @@ with pkgs;
   classads = callPackage ../development/libraries/classads { };
 
   classpath = callPackage ../development/libraries/java/classpath {
-    javac = gcj;
-    jvm = gcj;
+    javac = buildPackages.gcj;
+    jvm = buildPackages.gcj;
     gconf = gnome2.GConf;
   };
 
@@ -7350,7 +7280,11 @@ with pkgs;
 
   glibc = callPackage ../development/libraries/glibc {
     installLocales = config.glibc.locales or false;
-    gccCross = null;
+    gccCross =
+      if crossSystem != null
+      then buildPackages.gccCrossStageStatic
+      else null;
+    inherit (buildPackages) linuxHeaders;
   };
 
   glibc_memusage = callPackage ../development/libraries/glibc {
@@ -7358,19 +7292,25 @@ with pkgs;
     withGd = true;
   };
 
-  glibcCross = forcedNativePackages.glibc.override {
-    gccCross = gccCrossStageStatic;
-    linuxHeaders = linuxHeadersCross;
-  };
-
-  # We can choose:
-  libcCrossChooser = name: if name == "glibc" then glibcCross
-    else if name == "uclibc" then uclibcCross
-    else if name == "msvcrt" then windows.mingw_w64
-    else if name == "libSystem" then darwin.xcode
-    else throw "Unknown libc";
+  libc =
+    if crossSystem != null
+    then
+      { # switch
+        "glibc" = glibc;
+        "uclibc" = uclibc;
+        "msvcrt" = windows.mingw_w64;
+        "libSystem" = darwin.xcode;
+      }.${crossSystem.libc} or (throw "Unknown libc")
+    else
+      if stdenv.isDarwin
+      then darwin.Libsystem
+      else glibc;
 
-  libcCross = assert targetPlatform != buildPlatform; libcCrossChooser targetPlatform.libc;
+  # Dummy libc used to build libc
+  libcTarget = assert targetPlatform != buildPlatform; { # Switch
+    "msvcrt" = windows.mingw_w64_headers;
+    "libSystem" = darwin.xcode;
+  }.${stdenv.cross.libc} or null;
 
   # Only supported on Linux
   glibcLocales = if stdenv.isLinux then callPackage ../development/libraries/glibc/locales.nix { } else null;
@@ -8270,20 +8210,24 @@ with pkgs;
   # glibc provides libiconv so systems with glibc don't need to build libiconv
   # separately, but we also provide libiconvReal, which will always be a
   # standalone libiconv, just in case you want it
-  libiconv = if hostPlatform != buildPlatform then
-    (if hostPlatform.libc == "glibc" then libcCross
-      else if hostPlatform.libc == "libSystem" then darwin.libiconv
-      else libiconvReal)
-    else if stdenv.isGlibc then glibcIconv stdenv.cc.libc
-    else if stdenv.isDarwin then darwin.libiconv
-    else libiconvReal;
-
-  glibcIconv = libc: let
-    inherit (builtins.parseDrvName libc.name) name version;
-    libcDev = lib.getDev libc;
+  libiconv =
+    if hostPlatform != buildPlatform
+    then
+      { # switch
+        "glibc" = glibcIconv;
+        "libSystem" = darwin.libiconv;
+      }.${hostSystem.libc} or libiconvReal
+    else
+      if stdenv.isGlibc then glibcIconv
+      else if stdenv.isDarwin then darwin.libiconv
+      else libiconvReal;
+
+  glibcIconv = let
+    inherit (builtins.parseDrvName glibc.name) name version;
+    glibcDev = lib.getDev glibc;
   in runCommand "${name}-iconv-${version}" {} ''
     mkdir -p $out/include
-    ln -sv ${libcDev}/include/iconv.h $out/include
+    ln -sv ${glibcDev}/include/iconv.h $out/include
   '';
 
   libiconvReal = callPackage ../development/libraries/libiconv {
@@ -8472,7 +8416,7 @@ with pkgs;
 
   libproxy = callPackage ../development/libraries/libproxy {
     stdenv = if stdenv.isDarwin
-      then overrideCC stdenv gcc
+      then overrideCC stdenv buildPackages.gcc
       else stdenv;
   };
 
@@ -9379,8 +9323,8 @@ with pkgs;
   resolv_wrapper = callPackage ../development/libraries/resolv_wrapper { };
 
   rhino = callPackage ../development/libraries/java/rhino {
-    javac = gcj;
-    jvm = gcj;
+    javac = buildPackages.gcj;
+    jvm = buildPackages.gcj;
   };
 
   rlog = callPackage ../development/libraries/rlog { };
@@ -10891,7 +10835,7 @@ with pkgs;
   cifs-utils = callPackage ../os-specific/linux/cifs-utils { };
 
   cockroachdb = callPackage ../servers/sql/cockroachdb {
-    gcc = gcc6; # needs gcc 6.0 and above
+    gcc = buildPackages.gcc6; # needs gcc 6.0 and above
   };
 
   conky = callPackage ../os-specific/linux/conky ({
@@ -11076,6 +11020,7 @@ with pkgs;
   # GNU/Hurd core packages.
   gnu = recurseIntoAttrs (callPackage ../os-specific/gnu {
     inherit platform;
+    glibcCross = glibc;
   });
 
   hwdata = callPackage ../os-specific/linux/hwdata { };
@@ -11156,25 +11101,35 @@ with pkgs;
 
   linuxHeaders = linuxHeaders_4_4;
 
-  linuxHeaders24Cross = forcedNativePackages.callPackage ../os-specific/linux/kernel-headers/2.4.nix {
-    cross = assert targetPlatform != buildPlatform; targetPlatform;
+  linuxHeaders_2_4 = callPackage ../os-specific/linux/kernel-headers/2.4.nix {
+    cross = targetPlatform;
   };
 
-  linuxHeaders26Cross = forcedNativePackages.callPackage ../os-specific/linux/kernel-headers/4.4.nix {
-    cross = assert targetPlatform != buildPlatform; targetPlatform;
+  linuxHeaders_2_6 = callPackage ../os-specific/linux/kernel-headers/4.4.nix {
+    cross = targetPlatform;
   };
 
-  linuxHeaders_3_18 = callPackage ../os-specific/linux/kernel-headers/3.18.nix { };
+  linuxHeaders_3_18 = callPackage ../os-specific/linux/kernel-headers/3.18.nix {
+    cross = targetPlatform;
+  };
 
-  linuxHeaders_4_4 = callPackage ../os-specific/linux/kernel-headers/4.4.nix { };
+  linuxHeaders_4_4 = callPackage ../os-specific/linux/kernel-headers/4.4.nix {
+    cross = targetPlatform;
+  };
 
   # We can choose:
-  linuxHeadersCrossChooser = ver : if ver == "2.4" then linuxHeaders24Cross
-    else if ver == "2.6" then linuxHeaders26Cross
-    else throw "Unknown linux kernel version";
-
-  linuxHeadersCross = assert targetPlatform != buildPlatform;
-    linuxHeadersCrossChooser targetPlatform.platform.kernelMajor;
+  linuxHeaders =
+    if stdenv ? cross
+    then
+      { # switch
+        "2.4" = linuxHeaders_2_4;
+        "2.6" = linuxHeaders_2_6;
+        "3.18" = linuxHeaders_3_18;
+        "4.4" = linuxHeaders_4_4;
+      }.${targetPlatform.platform.kernelMajor}
+        or (throw "Unknown linux kernel version")
+    else
+      linuxHeaders_4_4;
 
   kernelPatches = callPackage ../os-specific/linux/kernel/patches.nix { };
 
@@ -11835,13 +11790,14 @@ with pkgs;
 
   ubootGuruplug = callPackage ../misc/uboot/guruplug.nix { };
 
-  uclibc = callPackage ../os-specific/linux/uclibc { };
-
-  uclibcCross = lowPrio (callPackage ../os-specific/linux/uclibc {
-    linuxHeaders = linuxHeadersCross;
-    gccCross = gccCrossStageStatic;
-    cross = assert targetPlatform != buildPlatform; targetPlatform;
-  });
+  uclibc = callPackage ../os-specific/linux/uclibc {
+    cross = if targetPlatform != buildPlatform then targetPlatform else null;
+    gccCross =
+      if crossSystem != null
+      then gccCrossStageStatic
+      else null;
+    inherit (buildPackages) linuxHeaders;
+  };
 
   udev = systemd;
   libudev = udev;
@@ -11921,8 +11877,8 @@ with pkgs;
     };
 
     mingw_w64 = callPackage ../os-specific/windows/mingw-w64 {
-      gccCross = gccCrossStageStatic;
-      binutilsCross = binutilsCross;
+      gccCross = buildPackages.gccCrossStageStatic;
+      binutilsCross = binutils;
     };
 
     mingw_w64_headers = callPackage ../os-specific/windows/mingw-w64 {
@@ -12411,7 +12367,7 @@ with pkgs;
   afterstep = callPackage ../applications/window-managers/afterstep {
     fltk = fltk13;
     gtk = gtk2;
-    stdenv = overrideCC stdenv gcc49;
+    stdenv = overrideCC stdenv buildPackages.gcc49;
   };
 
   ahoviewer = callPackage ../applications/graphics/ahoviewer { };
@@ -13906,7 +13862,7 @@ with pkgs;
   };
 
   kiwix = callPackage ../applications/misc/kiwix {
-    stdenv = overrideCC stdenv gcc49;
+    stdenv = overrideCC stdenv buildPackages.gcc49;
   };
 
   konversation = qt5.callPackage ../applications/networking/irc/konversation/1.6.nix { };
@@ -15702,8 +15658,8 @@ with pkgs;
 
   xdotool = callPackage ../tools/X11/xdotool { };
 
-  xen_4_5 = callPackage ../applications/virtualization/xen/4.5.nix { stdenv = overrideCC stdenv gcc49; };
-  xen_xenServer = callPackage ../applications/virtualization/xen/4.5.nix { xenserverPatched = true; stdenv = overrideCC stdenv gcc49; };
+  xen_4_5 = callPackage ../applications/virtualization/xen/4.5.nix { stdenv = overrideCC stdenv buildPackages.gcc49; };
+  xen_xenServer = callPackage ../applications/virtualization/xen/4.5.nix { xenserverPatched = true; stdenv = overrideCC stdenv buildPackages.gcc49; };
   xen = xen_4_5;
 
   win-spice = callPackage ../applications/virtualization/driver/win-spice { };
@@ -16827,7 +16783,7 @@ with pkgs;
   alliance = callPackage ../applications/science/electronics/alliance { };
 
   archimedes = callPackage ../applications/science/electronics/archimedes {
-    stdenv = overrideCC stdenv gcc49;
+    stdenv = overrideCC stdenv buildPackages.gcc49;
   };
 
   bcftools = callPackage ../applications/science/biology/bcftools { };
@@ -17578,7 +17534,7 @@ with pkgs;
   mongoc = callPackage ../development/libraries/mongoc { };
 
   mupen64plus = callPackage ../misc/emulators/mupen64plus {
-    stdenv = overrideCC stdenv gcc49;
+    stdenv = overrideCC stdenv buildPackages.gcc49;
   };
 
   inherit (callPackages ../tools/package-management/nix {
diff --git a/pkgs/top-level/build-wrappers.nix b/pkgs/top-level/build-wrappers.nix
new file mode 100644
index 000000000000..d8bba7590982
--- /dev/null
+++ b/pkgs/top-level/build-wrappers.nix
@@ -0,0 +1,113 @@
+# Build-time wrapers referencing run-time packages
+#
+# There are a few simple rules on deps that apply to the vast majority of
+# packages: packages used at build-time are native, packages used at run-time
+# are foreign, a run-time dep of a build-time dep is a transative build-time
+# dep. The overal principle here is a run-time dep is a same phase/stage dep,
+# while a build-time dep is a previous phase/stage dep; a package should never
+# depend on a future phase/stage.
+#
+# The glaring exception to this is certain wrappers around build tools
+# (especially compilers) that inject run-time dependencies into the artifacts
+# these tools create. The inject dependencies belong in a future stage than the
+# wrapped tool or the wrapper script, as they are run-time with respect to the
+# artifacts built by the tool, not the tool itself.
+#
+# Where possible, its best to avoid the need for such wrappers, but this cannot
+# always be readily accomplished, hence the purpose of this package
+# index. `__targetPackages` is the future stage from which to drawn these
+# downstream dependencies. Care must be taken to avoid cycles--i.e. use
+# unwrapped or less-wrapped version of the tools when building the packages that
+# are then injected here.
+#
+# As an added bonus, since these wrappers are only available as part of
+# `buidlPackages`, it will be slightly harder to accidently depend on compilers
+# at runtime, which is usually a mistake.
+self: super:
+
+with self;
+
+{
+  wrapCCWith = ccWrapper: libc: extraBuildCommands: baseCC: ccWrapper {
+    nativeTools = stdenv.cc.nativeTools or false;
+    nativeLibc = stdenv.cc.nativeLibc or false;
+    nativePrefix = stdenv.cc.nativePrefix or "";
+    cc = baseCC;
+    dyld = if stdenv.isDarwin then darwin.dyld else null;
+    isGNU = baseCC.isGNU or false;
+    isClang = baseCC.isClang or false;
+    inherit libc extraBuildCommands;
+  };
+
+  ccWrapperFun = callPackage ../build-support/cc-wrapper;
+
+  wrapCC = wrapCCWith ccWrapperFun __targetPackages.libc "";
+  # legacy version, used for gnat bootstrapping
+  wrapGCC-old = baseGCC: callPackage ../build-support/gcc-wrapper-old {
+    nativeTools = stdenv.cc.nativeTools or false;
+    nativeLibc = stdenv.cc.nativeLibc or false;
+    nativePrefix = stdenv.cc.nativePrefix or "";
+    gcc = baseGCC;
+    libc = glibc;
+  };
+
+  wrapGCCCross =
+    {gcc, libc, binutils, cross, shell ? "", name ? "gcc-cross-wrapper"}:
+
+    callPackage ../build-support/gcc-cross-wrapper {
+      nativeTools = false;
+      nativeLibc = false;
+      noLibc = (libc == null);
+      inherit gcc binutils libc shell name cross;
+    };
+
+  gccCrossStageStatic = assert stdenv ? cross; wrapGCCCross {
+    gcc = gccCrossStageStatic-unwrapped;
+    libc = libcTarget;
+    inherit binutils;
+    inherit (stdenv) cross;
+  };
+
+  # Only needed for mingw bootstrapping
+  gccCrossMingw2 = assert stdenv ? cross; wrapGCCCross {
+    gcc = gccCrossStageStatic-unwrapped;
+    libc = windows.mingw_headers2;
+    inherit binutils;
+    inherit (stdenv) cross;
+  };
+
+  gccCrossStageFinal = assert stdenv ? cross; wrapGCCCross {
+    gcc = gccCrossStageFinal-unwrapped;
+    inherit (__targetPackages) libc;
+    inherit binutils;
+    inherit (stdenv) cross;
+  };
+
+  gcc45 = wrapCC gcc45-unwrapped;
+  gcc48 = wrapCC gcc48-unwrapped;
+  gcc49 = wrapCC gcc49-unwrapped;
+  gcc5 = wrapCC gcc5-unwrapped;
+  gcc6 = wrapCC gcc6-unwrapped;
+  gcc = wrapCC gcc-unwrapped;
+
+  gcc_debug = wrapCC gcc_debug-unwrapped;
+
+  gfortran48 = wrapCC gfortran48-unwrapped;
+  gfortran49 = wrapCC gfortran49-unwrapped;
+  gfortran5 = wrapCC gfortran5-unwrapped;
+  gfortran6 = wrapCC gfortran6-unwrapped;
+
+  gcj49 = wrapCC gcj49-unwrapped;
+  gcj = wrapCC gcj-unwrapped;
+
+  gnat45 = wrapCC gnat45-unwrapped;
+  gnat = wrapCC gnat-unwrapped;
+
+  gnatboot = wrapGCC-old  gnatboot-unwrapped;
+
+  gccgo49 = wrapCC gccgo49-unwrapped;
+  gccgo = wrapCC gccgo-unwrapped;
+
+  clang_35 = wrapCC llvmPackages_35.clang;
+  clang_34 = wrapCC llvmPackages_34.clang;
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 51703404ac4c..7b48f654300e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1945,7 +1945,7 @@ in {
       sha256 = "1ajmflvvlkflrcmqmkrx0zaira84z8kv4ssb2jprfwvjh8vfkysb";
     };
 
-    buildInputs = [ pkgs.gcc ];
+    buildInputs = [ pkgs.buildPackages.gcc ];
     propagatedBuildInputs = [ pkgs.wirelesstools ];
 
     meta = {
@@ -7201,7 +7201,7 @@ in {
     };
 
     buildInputs = [
-      pkgs.gcc
+      pkgs.buildPackages.gcc
       pkgs.gmp
     ];
 
@@ -7221,7 +7221,7 @@ in {
     };
 
     buildInputs = [
-      pkgs.gcc
+      pkgs.buildPackages.gcc
       pkgs.gmp
       pkgs.mpfr
       pkgs.libmpc
@@ -22174,7 +22174,7 @@ in {
     propagatedBuildInputs = with self; [ numpy scipy matplotlib pyqt4
       cython ];
 
-    buildInputs = [ pkgs.gcc pkgs.qt4 pkgs.blas self.nose ];
+    buildInputs = [ pkgs.buildPackages.gcc pkgs.qt4 pkgs.blas self.nose ];
 
     meta = {
       description = "QuTiP - Quantum Toolbox in Python";
@@ -31035,7 +31035,7 @@ EOF
     propagatedBuildInputs = with self; [ numpy six protobuf3_0_0b2 pkgs.swig mock];
 
     preFixup = ''
-      RPATH="${stdenv.lib.makeLibraryPath [ pkgs.gcc.cc.lib pkgs.zlib ]}"
+      RPATH="${stdenv.lib.makeLibraryPath [ pkgs.buildPackages.gcc.cc.lib pkgs.zlib ]}"
       find $out -name '*.so' -exec patchelf --set-rpath "$RPATH" {} \;
     '';
 
@@ -31060,13 +31060,13 @@ EOF
     };
 
     buildInputs = with self; [ pkgs.swig ];
-    propagatedBuildInputs = with self; [ numpy six protobuf3_0 pkgs.cudatoolkit75 pkgs.cudnn5_cudatoolkit75 pkgs.gcc49 self.mock ];
+    propagatedBuildInputs = with self; [ numpy six protobuf3_0 pkgs.cudatoolkit75 pkgs.cudnn5_cudatoolkit75 pkgs.buildPackages.gcc49 self.mock ];
 
     # Note that we need to run *after* the fixup phase because the
     # libraries are loaded at runtime. If we run in preFixup then
     # patchelf --shrink-rpath will remove the cuda libraries.
     postFixup = let rpath = stdenv.lib.makeLibraryPath [
-      pkgs.gcc49.cc.lib
+      pkgs.buildPackages.gcc49.cc.lib
       pkgs.zlib pkgs.cudatoolkit75
       pkgs.cudnn5_cudatoolkit75
       pkgs.linuxPackages.nvidia_x11
diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index a22587d5b576..eed7046d498a 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -65,7 +65,7 @@ let
   splicedPackages =
     if actuallySplice
     then splicer defaultBuildScope defaultRunScope
-    else pkgs // pkgs.xorg;
+    else import ./build-wrappers.nix pkgs // pkgs.xorg;
 
 in
 
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 0fdcc4b24199..0d9d4a617660 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -122,6 +122,18 @@ let
       res self;
     in res;
 
+  # Build wrappers are added in anticipation of there being a successor stage
+  # using this stage as its `buildPackages` (or this stage being built against
+  # itself. As such, it is the only semi-acceptable use of `__targetPackages`.
+  #
+  # Note that if `__targetPackages` is `{}`, then we know there is no successor
+  # stage, so we don't need to apply this. This is a small half-measure to help
+  # catch improperly *using* wrappers from `pkgs` instead of `buildPackages`.
+  buildWrappers = self: super:
+    if targetPackages == {}
+    then {};
+    else import ./splice.nix self
+
   aliases = self: super: import ./aliases.nix super;
 
   # stdenvOverrides is used to avoid having multiple of versions
@@ -149,6 +161,7 @@ let
     trivialBuilders
     splice
     allPackages
+    buildWrappers
     aliases
     stdenvOverrides
     configOverrides
