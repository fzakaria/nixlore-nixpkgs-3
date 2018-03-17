From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/44] make bulding libgcc work.
Date: Sat, 17 Mar 2018 15:42:19 +0000
Message-ID: <37254.patch.1353a6eb2568@nixpkgs.nixlore.dev>
In-Reply-To: <37254@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254/commits/1353a6eb25688e9b7301bf01ddb0899793797186
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/7/default-ng-prebuilt.nix   | 26 ++++++--
 .../compilers/gcc/7/default-ng.nix            | 44 +++++++++++---
 pkgs/os-specific/windows/mingw-w64/common.nix | 19 ++++++
 .../os-specific/windows/mingw-w64/default.nix | 18 +++---
 .../os-specific/windows/mingw-w64/headers.nix | 10 ++--
 .../windows/mingw-w64/pthreads.nix            |  4 +-
 pkgs/top-level/all-packages.nix               | 59 +++++++++++++++++--
 7 files changed, 148 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/compilers/gcc/7/default-ng-prebuilt.nix b/pkgs/development/compilers/gcc/7/default-ng-prebuilt.nix
index ee7e278d3b2a..9ccdabd13d60 100644
--- a/pkgs/development/compilers/gcc/7/default-ng-prebuilt.nix
+++ b/pkgs/development/compilers/gcc/7/default-ng-prebuilt.nix
@@ -6,8 +6,10 @@
 , langGo ? false
 # build deps
 , gmp, mpfr, libmpc
+, binutils
 , extraBuildInputs ? []
 , extraConfigureFlags ? []
+, threadModel ? "posix"
 , ... }:
 
 with stdenv.lib;
@@ -24,9 +26,20 @@ in stdenv.mkDerivation ({
 
   buildInputs = [
     gmp mpfr libmpc #libelf
-    stdenv.cc.bintools # For linking code at run-time
+    binutils
   ] ++ extraBuildInputs;
 
+  # bould out of tree. We don't use `pwd` in the `configureScript` so
+  # that we do not hardcode the build location.  We are going to re-use
+  # the build folder in a different derivation again when actually
+  # installing `gcc`, `libgcc`, ...
+  preConfigure = ''
+    mkdir ../build
+    cd ../build
+
+    configureScript="../$sourceRoot/configure"
+  '';
+
   configurePlatforms = [ "build" "host" ] ++ optional (targetPlatform != hostPlatform) "target";
 
   configureFlags = [
@@ -50,12 +63,12 @@ in stdenv.mkDerivation ({
       "--with-mpfr-lib=${mpfr.out}/lib"
       "--with-mpc=${libmpc}"
 
-      "--with-threads=posix"
+      "--enable-threads=posix"
 
       # we need to ensure that we set the proper assembler and linker. If we don't
       # we can't change this at runtime anymore -- m(
-      "--with-as=${targetPackages.stdenv.cc.bintools}/bin/${targetPlatform.config}-as"
-      "--with-ld=${targetPackages.stdenv.cc.bintools}/bin/${targetPlatform.config}-ld"
+      "--with-as=${binutils}/bin/${targetPlatform.config}-as"
+      "--with-ld=${binutils}/bin/${targetPlatform.config}-ld"
     ] ++ extraConfigureFlags;
 
   # don't fail with: error: format string is not a string literal (potentially insecure) [-Werror,-Wformat-security]
@@ -64,7 +77,10 @@ in stdenv.mkDerivation ({
 
   makeFlags = [ "all-gcc" ];
   # installTargets = "install-${component}";
-  installPhase = "mkdir -p $out && tar -czf $out/prebuilt.tar.gz .";
+  installPhase = ''
+    cd ..
+    mkdir -p $out && tar -czf $out/prebuilt.tar.gz "$sourceRoot" build
+  '';
   fixpuPhase = "";
   dontPatchShebangs = true;
 })
diff --git a/pkgs/development/compilers/gcc/7/default-ng.nix b/pkgs/development/compilers/gcc/7/default-ng.nix
index 5298ba2ab803..07ca83bb514e 100644
--- a/pkgs/development/compilers/gcc/7/default-ng.nix
+++ b/pkgs/development/compilers/gcc/7/default-ng.nix
@@ -1,4 +1,4 @@
-{ stdenv, targetPackages, gcc-prebuilt, component, hostPlatform, targetPlatform
+{ stdenv, targetPackages, windows, gcc-prebuilt, component, hostPlatform, targetPlatform
 , gmp, mpfr, libmpc, gcc, extraBuildInputs ? [] }:
 
 with stdenv.lib;
@@ -11,22 +11,38 @@ in stdenv.mkDerivation ({
   buildInputs = extraBuildInputs ++ [
     gcc-prebuilt
     gmp mpfr libmpc
-    targetPackages.stdenv.cc.bintools
-  ] ++ optional (component != "gcc") gcc;
+  ];
 
   src = "${gcc-prebuilt}/prebuilt.tar.gz";
   # prebuilt doesn't have a root directory.
   setSourceRoot = "sourceRoot=`pwd`";
 
+  # We'll need to replace all the paths to the prebuilt version
+  # with the current $out as the prefix.  We also need to injet
+  # -B to the mingw_w64/lib folder so we find libcrt2.o and
+  # the other windows libraires (libmvcrt, ...).  Adding -L
+  # would not help gcc find libcrt2.o.
+  #
+  # For pthread support also need to inject the include and lib
+  # dirs.  Ideally this would be handled by the cc-wrapper. But
+  # we still use the build cc here.
+  #
+  # TODO: the linking of the mingw_w64_headers into $out/mingw
+  #       is rather annoying but gcc currently expect them there.
+  #       Ideally I'd like to link them into `mingw` in the
+  #       libc (windows.mingw_w64).
   postPatch = ''
     echo "rewriting prefix from ${gcc-prebuilt} -> $out"
     find . \( -name mkheaders\* -o -name Makefile \) -exec \
       sed -i -e "s|${gcc-prebuilt}|$out|g" {} \;
+  '' + optionalString (component != "gcc") ''
+    sed -i -e 's|SYSROOT_CFLAGS_FOR_TARGET = |SYSROOT_CFLAGS_FOR_TARGET = -B${windows.mingw_w64}/lib -I${windows.mingw_w64_pthreads}/include -L${windows.mingw_w64_pthreads}/lib|g' build/Makefile
+    mkdir -p $out && ln -s ${windows.mingw_w64_headers} $out/mingw
   '';
 
   # don't fail with: error: format string is not a string literal (potentially insecure) [-Werror,-Wformat-security]
   hardeningDisable = [ "format" ];
-  enableParallelBuilding = true; # (component == "gcc"); #true;
+  enableParallelBuilding = true; #(component == "gcc"); #true;
 
   # We've already done the treewide configure
   # in the gcc-prebuilt.
@@ -35,10 +51,20 @@ in stdenv.mkDerivation ({
   '';
   dontStrip = true;
 
-#  outputs = [ "out" "lib" "man" "info" ];
+  # the -prebuilt tarball contains `gcc-X.Y` and `build`
+  # which is the out of tree build directory for gcc.
+  # So we'll change into it prior to buildinging/installing.
+  preBuild = ''
+    cd build
+  '';
+
   makeFlags = [ "all-${component}" ];
   installTargets = "install-${component}";
-#  postInstall = ''
-#    ls -lah $out/
-#  '';
-} // optionalAttrs (component == "gcc") { buildPhase = ""; })
+} // optionalAttrs (component == "gcc") {
+    # gcc has already been built by the -prebuilt step.
+    # as such, we don't need to rebuild it here.
+    # Maybe we can skip this hack, and just run make
+    # it should be a no-op mostly anyway, and would
+    # simplify the expression.
+    buildPhase = "";
+})
diff --git a/pkgs/os-specific/windows/mingw-w64/common.nix b/pkgs/os-specific/windows/mingw-w64/common.nix
index 4ba874615a09..6a9d714da88e 100644
--- a/pkgs/os-specific/windows/mingw-w64/common.nix
+++ b/pkgs/os-specific/windows/mingw-w64/common.nix
@@ -1,3 +1,22 @@
+# The Mingw-w64 toolchain
+# =======================
+#
+# The mingw-w64 toolchain provides whas is essentially the msvcrt (libc for windows).
+# It comes in the following components:
+# - headers. These proivde the basic headers needed to build against the msvcrt.
+# - msvcrt. The libc itself (headers + lirbary)
+# - winpthreads. A pthreads implementation for windows. This is notably required
+#   to allow GCC to use the posix thread-model, which is an essential requirement
+#   for c++11 support in GCC.
+#
+# Installation instructions can be found at
+# https://sourceforge.net/p/mingw-w64/wiki2/Cross%20Win32%20and%20Win64%20compiler/
+#
+# Note: while the installation instruction explicitly state that we need to place
+#       the headers and crt into <target> as of v3. This does not seem to be acurate
+#       anymore.  As nix CC wrapper picks up the ~include~ folder from ~$out~, we will
+#       use just ~$out~ instead of ~$out/x86_64-w64-mingw~.
+#
 { fetchurl }:
 
 rec {
diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
index 13b6d0cd8ef3..234a6899ad27 100644
--- a/pkgs/os-specific/windows/mingw-w64/default.nix
+++ b/pkgs/os-specific/windows/mingw-w64/default.nix
@@ -1,21 +1,21 @@
-{ stdenv, callPackage, targetPlatform }:
+{ stdenv, callPackage, targetPlatform, windows }:
 with stdenv.lib;
 let inherit (callPackage ./common.nix {}) name src;
 in stdenv.mkDerivation {
-#  buildInputs = [ windows.mingw_w64_headers ];
 
   name = name + "-msvcrt";
   inherit src;
 
+  buildInputs = [ windows.mingw_w64_headers ];
+
   dontStrip = true;
   hardeningDisable = [ "stackprotector" "fortify" ];
 
-  # https://sourceforge.net/p/mingw-w64/wiki2/Cross%20Win32%20and%20Win64%20compiler/
-  # specifies that the headers should be in
-  prefix = "\${out}/${targetPlatform.config}";
+  preConfigure = ''
+    cd mingw-w64-crt
+  '';
 
-  configureFlags = [
-    "--enable-idl"
-    "--enable-secure-api"
-  ];
+  postInstall = ''
+    ln -s ${windows.mingw_w64_headers} $out/mingw
+  '';
 }
diff --git a/pkgs/os-specific/windows/mingw-w64/headers.nix b/pkgs/os-specific/windows/mingw-w64/headers.nix
index 47b72007bb12..76f7973a1749 100644
--- a/pkgs/os-specific/windows/mingw-w64/headers.nix
+++ b/pkgs/os-specific/windows/mingw-w64/headers.nix
@@ -7,11 +7,13 @@ in stdenvNoCC.mkDerivation {
   name = name + "-headers" + stdenvNoCC.lib.optionalString (targetPlatform != hostPlatform) "-${targetPlatform.config}";
   inherit src;
 
-  # https://sourceforge.net/p/mingw-w64/wiki2/Cross%20Win32%20and%20Win64%20compiler/
-  # specifies that the headers should be in
-  prefix = "\${out}/${targetPlatform.config}";
-
   preConfigure = ''
     cd mingw-w64-headers
   '';
+
+  configureFlags = [
+    "--enable-idl"
+    "--enable-secure-api"
+    # "--with-default-win32-winnt=0x600"
+  ];
 }
diff --git a/pkgs/os-specific/windows/mingw-w64/pthreads.nix b/pkgs/os-specific/windows/mingw-w64/pthreads.nix
index 60baaf1e6c1f..02471b107f32 100644
--- a/pkgs/os-specific/windows/mingw-w64/pthreads.nix
+++ b/pkgs/os-specific/windows/mingw-w64/pthreads.nix
@@ -1,10 +1,12 @@
-{ stdenv, callPackage }:
+{ stdenv, callPackage, windows }:
 with stdenv.lib;
 let inherit (callPackage ./common.nix {}) name src;
 in stdenv.mkDerivation {
   name = name + "-pthreads";
   inherit src;
 
+  buildInputs = [ windows.mingw_w64_headers windows.mingw_w64 ];
+
   preConfigure = ''
     cd mingw-w64-libraries/winpthreads
   '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3cf810f87c98..b9cc528937ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6160,7 +6160,12 @@ with pkgs;
   crossLibcStdenv = buildPackages.makeStdenvCross {
     inherit (buildPackages.buildPackages) stdenv;
     inherit buildPlatform hostPlatform targetPlatform;
-    cc = buildPackages.gccCrossStageStatic;
+    cc = buildPackages.gcc7-ng-msvcrt; #gccCrossStageStatic;
+  };
+  crossLibcStdenvNolibc = buildPackages.makeStdenvCross {
+    inherit (buildPackages.buildPackages) stdenv;
+    inherit buildPlatform hostPlatform targetPlatform;
+    cc = buildPackages.gcc7-ng-nolibc; #gccCrossStageStatic;
   };
 
   # The GCC used to build libc for the target platform. Normal gccs will be
@@ -6262,6 +6267,50 @@ with pkgs;
     isl = if !stdenv.isDarwin then isl_0_17 else null;
   }));
 
+  # the idea is the following:
+  # - build binutils with the build-cc, and build-libc
+  # - prebuild gcc with the build-cc, and build-libc
+  # == Now we have a gcc that targets the target
+  # - install gcc from the prebuilt-gcc.
+  # - build libc (msvcrt) with the gcc we just built
+  #   - link the mingw-headers into a mingw symlink
+  #     into the msvcrt result.
+  # == Now we also have a libc that targets the target.
+  # - using the msvcrt we just built, set --sysroot
+  #   and build winpthreads
+  # - finish building the rest of gcc. (libgcc, ...)
+
+  gcc7-ng-prebuilt =
+    let libc = targetPackages.windows.mingw_w64_headers;
+        bintools = wrapBintoolsWith { bintools = binutils-unwrapped; libc = libc; };
+    in callPackage ../development/compilers/gcc/7/default-ng-prebuilt.nix { binutils = bintools; };
+
+  gcc7-ng-nolibc =
+    let libc = targetPackages.windows.mingw_w64_headers;
+        bintools = wrapBintoolsWith { bintools = binutils-unwrapped; libc = libc; };
+    in wrapCCWith {
+     cc = callPackage ../development/compilers/gcc/7/default-ng.nix { gcc-prebuilt = gcc7-ng-prebuilt; component = "gcc"; };
+     libc = libc;
+     bintools = bintools;
+  };
+
+  gcc7-ng-msvcrt =
+    let libc = targetPackages.windows.mingw_w64;
+        bintools = wrapBintoolsWith { bintools = binutils-unwrapped; libc = libc; };
+    in wrapCCWith {
+     cc = callPackage ../development/compilers/gcc/7/default-ng.nix { gcc-prebuilt = gcc7-ng-prebuilt; component = "gcc"; };
+     libc = libc;
+     bintools = bintools;
+  };
+
+  # this is a rather convoluted setup to achive the following:
+  # still use the build machiens CC, yet build a target library.
+  gcc7-ng-libgcc = callPackage ../development/compilers/gcc/7/default-ng.nix { gcc-prebuilt = buildPackages.gcc7-ng-prebuilt; component = "target-libgcc";
+    stdenv = buildPackages.stdenv; #crossLibcStdenv;
+    extraBuildInputs = [ windows.mingw_w64 buildPackages.binutils-unwrapped windows.mingw_w64_pthreads ];
+    inherit (buildPackages) gmp mpfr libmpc;
+  };
+
   gcc8 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/8 {
     inherit noSysDirs;
 
@@ -11433,7 +11482,7 @@ with pkgs;
 
   rlog = callPackage ../development/libraries/rlog { };
 
-  rocksdb = callPackage ../development/libraries/rocksdb { jemalloc = jemalloc450; };
+  rocksdb = callPackage ../development/libraries/rocksdb { stdenv = overrideCC stdenv gcc7-ng-msvcrt; jemalloc = jemalloc450; };
 
   rocksdb_lite = rocksdb.override { enableLite = true; };
 
@@ -14227,12 +14276,14 @@ with pkgs;
     };
 
     mingw_w64 = callPackage ../os-specific/windows/mingw-w64 {
-      stdenv = crossLibcStdenv;
+      stdenv = crossLibcStdenvNolibc;
     };
 
     mingw_w64_headers = callPackage ../os-specific/windows/mingw-w64/headers.nix { };
 
-    mingw_w64_pthreads = callPackage ../os-specific/windows/mingw-w64/pthreads.nix { };
+    mingw_w64_pthreads = callPackage ../os-specific/windows/mingw-w64/pthreads.nix {
+      stdenv = crossLibcStdenv;
+    };
 
     pthreads = callPackage ../os-specific/windows/pthread-w32 {
       mingw_headers = mingw_headers3;
