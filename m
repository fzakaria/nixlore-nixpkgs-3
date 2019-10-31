From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] Windows cross with LLVM: Init
Date: Thu, 31 Oct 2019 13:31:20 +0000
Message-ID: <72366.patch.b856ef7c48e5@nixpkgs.nixlore.dev>
In-Reply-To: <72366@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366/commits/b856ef7c48e5a0b7e7fd7ea315aee5d2211816ac
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[1] Proved incredably useful. Thanks @est31!

[1]: https://github.com/est31/msvc-wine-rust/blob/master/dl.sha256
---
 lib/systems/default.nix                       |  2 +-
 lib/systems/examples.nix                      | 10 +++++++
 .../bintools-wrapper/default.nix              |  2 +-
 pkgs/build-support/cc-wrapper/default.nix     |  2 ++
 .../compilers/llvm/8/compiler-rt/default.nix  |  3 ++-
 pkgs/development/compilers/llvm/8/default.nix | 23 ++++++++++++----
 pkgs/stdenv/cross/default.nix                 |  2 +-
 pkgs/stdenv/generic/make-derivation.nix       |  6 ++++-
 pkgs/top-level/all-packages.nix               | 27 +++++++++++++++++--
 9 files changed, 65 insertions(+), 12 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 21b00374da47..1637f5c0c64f 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -29,7 +29,7 @@ rec {
       # Derived meta-data
       libc =
         /**/ if final.isDarwin              then "libSystem"
-        else if final.isMinGW               then "msvcrt"
+        else if final.isWindows             then "msvcrt"
         else if final.isWasi                then "wasilibc"
         else if final.isRedox               then "relibc"
         else if final.isMusl                then "musl"
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 9c0013c39778..35cc5742d8bd 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -248,6 +248,16 @@ rec {
     libc = "msvcrt"; # This distinguishes the mingw (non posix) toolchain
   };
 
+  windowsLlvm32 = {
+    config = "i686-pc-windows-msvc";
+    useLLVM = true;
+  };
+
+  windowsLlvm64 = {
+    config = "x86_64-pc-windows-msvc";
+    useLLVM = true;
+  };
+
   # BSDs
 
   amd64-netbsd = lib.warn "The amd64-netbsd system example is deprecated. Use x86_64-netbsd instead." x86_64-netbsd;
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 2a4f0410b00d..5304986600d2 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -293,7 +293,7 @@ stdenv.mkDerivation {
       hardening_unsupported_flags+=" pic"
     ''
 
-    + optionalString targetPlatform.isAvr ''
+    + optionalString (targetPlatform.isAvr || targetPlatform.isWindows && targetPlatform.useLLVM or false) ''
       hardening_unsupported_flags+=" relro bindnow"
     ''
 
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 14317cbe4cc5..c900439d7ad4 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -465,6 +465,8 @@ stdenv.mkDerivation {
       hardening_unsupported_flags+=" pic"
     '' + optionalString targetPlatform.isMinGW ''
       hardening_unsupported_flags+=" stackprotector"
+    '' + optionalString targetPlatform.isWindows ''
+      hardening_unsupported_flags+=" pic"
     '' + optionalString targetPlatform.isAvr ''
       hardening_unsupported_flags+=" stackprotector pic"
     '' + optionalString (targetPlatform.libc == "newlib") ''
diff --git a/pkgs/development/compilers/llvm/8/compiler-rt/default.nix b/pkgs/development/compilers/llvm/8/compiler-rt/default.nix
index 3da3d59d1110..b7d88dbb445e 100644
--- a/pkgs/development/compilers/llvm/8/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/8/compiler-rt/default.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation {
   ] ++ lib.optionals (useLLVM) [
     "-DCOMPILER_RT_BUILD_BUILTINS=ON"
     "-DCMAKE_C_FLAGS=-nodefaultlibs"
+    "-DCMAKE_C_FLAGS=-ffreestanding"
     #https://stackoverflow.com/questions/53633705/cmake-the-c-compiler-is-not-able-to-compile-a-simple-test-program
     "-DCMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY"
   ] ++ lib.optionals (bareMetal) [
@@ -55,7 +56,7 @@ stdenv.mkDerivation {
     ../../common/compiler-rt/glibc.patch
     ./codesign.patch # Revert compiler-rt commit that makes codesign mandatory
   ]# ++ lib.optional stdenv.hostPlatform.isMusl ./sanitizers-nongnu.patch
-    ++ lib.optional (useLLVM) ./crtbegin-and-end.patch
+    ++ lib.optional (useLLVM && !stdenv.hostPlatform.isWindows) ./crtbegin-and-end.patch
     ++ lib.optional stdenv.hostPlatform.isAarch32 ./armv7l.patch;
 
   # TSAN requires XPC on Darwin, which we have no public/free source files for. We can depend on the Apple frameworks
diff --git a/pkgs/development/compilers/llvm/8/default.nix b/pkgs/development/compilers/llvm/8/default.nix
index 6d6d8b4f7830..109f70c68b16 100644
--- a/pkgs/development/compilers/llvm/8/default.nix
+++ b/pkgs/development/compilers/llvm/8/default.nix
@@ -25,6 +25,8 @@ let
       ln -s "${cc}/lib/clang/${release_version}/include" "$rsrc"
       ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
       echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
+    '' + stdenv.lib.optionalString (stdenv.targetPlatform.isWindows) ''
+      echo "-fuse-ld=lld" >> $out/nix-support/cc-cflags
     '';
   in {
 
@@ -55,7 +57,9 @@ let
 
     libclang = tools.clang-unwrapped.lib;
 
-    clang = if stdenv.cc.isGNU then tools.libstdcxxClang else tools.libcxxClang;
+    clang = if stdenv.cc.isGNU then tools.libstdcxxClang
+      else  if stdenv.targetPlatform.isWindows then tools.msvcxxrtClang
+      else tools.libcxxClang;
 
     libstdcxxClang = wrapCCWith rec {
       cc = tools.clang-unwrapped;
@@ -67,6 +71,14 @@ let
       extraBuildCommands = mkExtraBuildCommands cc;
     };
 
+    msvcxxrtClang = wrapCCWith rec {
+      cc = tools.clang-unwrapped;
+      extraPackages = [
+        targetLlvmLibraries.compiler-rt
+      ];
+      extraBuildCommands = mkExtraBuildCommands cc;
+    };
+
     libcxxClang = wrapCCWith rec {
       cc = tools.clang-unwrapped;
       libcxx = targetLlvmLibraries.libcxx;
@@ -92,20 +104,21 @@ let
 
     lldClang = wrapCCWith rec {
       cc = tools.clang-unwrapped;
-      libcxx = targetLlvmLibraries.libcxx;
+      libcxx = if stdenv.targetPlatform.isWindows then null else targetLlvmLibraries.libcxx;
       bintools = wrapBintoolsWith {
         inherit (tools) bintools;
       };
-      extraPackages = [
+      extraPackages = stdenv.lib.optionals (!stdenv.targetPlatform.isWindows) [
         targetLlvmLibraries.libcxxabi
+      ] ++ [
         targetLlvmLibraries.compiler-rt
-      ] ++ lib.optionals (!stdenv.targetPlatform.isWasm) [
+      ] ++ lib.optionals (!stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isWindows) [
         targetLlvmLibraries.libunwind
       ];
       extraBuildCommands = ''
         echo "-rtlib=compiler-rt -Wno-unused-command-line-argument" >> $out/nix-support/cc-cflags
         echo "-B${targetLlvmLibraries.compiler-rt}/lib" >> $out/nix-support/cc-cflags
-      '' + lib.optionalString (!stdenv.targetPlatform.isWasm) ''
+      '' + lib.optionalString (!stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isWindows) ''
         echo "--unwindlib=libunwind" >> $out/nix-support/cc-cflags
       '' + lib.optionalString stdenv.targetPlatform.isWasm ''
         echo "-fno-exceptions" >> $out/nix-support/cc-cflags
diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index ed2b291ca2a1..04e34673bf9b 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -74,7 +74,7 @@ in lib.init bootStages ++ [
              (hostPlatform.isLinux && !buildPlatform.isLinux)
              [ buildPackages.patchelf ]
         ++ lib.optional
-             (let f = p: !p.isx86 || builtins.elem p.libc [ "musl" "wasilibc" "relibc" ] || p.isiOS || p.isGenode;
+             (let f = p: !p.isx86 || builtins.elem p.libc [ "musl" "wasilibc" "relibc" ] || p.isiOS || p.isGenode || p.isWindows;
                in f hostPlatform && !(f buildPlatform) )
              buildPackages.updateAutotoolsGnuConfigScriptsHook
            # without proper `file` command, libtool sometimes fails
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 730c90c227c5..1eacf50f550f 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -282,7 +282,11 @@ in rec {
           ++ lib.optional (stdenv.hostPlatform.isDarwin) "-DCMAKE_OSX_ARCHITECTURES=${stdenv.hostPlatform.darwinArch}"
           ++ lib.optional (stdenv.buildPlatform.uname.system != null) "-DCMAKE_HOST_SYSTEM_NAME=${stdenv.buildPlatform.uname.system}"
           ++ lib.optional (stdenv.buildPlatform.uname.processor != null) "-DCMAKE_HOST_SYSTEM_PROCESSOR=${stdenv.buildPlatform.uname.processor}"
-          ++ lib.optional (stdenv.buildPlatform.uname.release != null) "-DCMAKE_HOST_SYSTEM_VERSION=${stdenv.buildPlatform.uname.release}";
+          ++ lib.optional (stdenv.buildPlatform.uname.release != null) "-DCMAKE_HOST_SYSTEM_VERSION=${stdenv.buildPlatform.uname.release}"
+          ++ lib.optional (stdenv.hostPlatform.parsed.kernel.name == "windows")
+            # TODO(@Ericson2314): probably bettter in the setup hook
+            "-DCMAKE_RC_COMPILER=${stdenv.hostPlatform.config}-llvm-rc"
+          ;
 
           mesonFlags = if mesonFlags == null then null else let
             # See https://mesonbuild.com/Reference-tables.html#cpu-families
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56c64948825a..d93fb710fe18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14610,7 +14610,28 @@ in
     else if name == "newlib" && stdenv.targetPlatform.isOr1k then targetPackages.or1k-newlib or or1k-newlib
     else if name == "newlib" then targetPackages.newlibCross or newlibCross
     else if name == "musl" then targetPackages.muslCross or muslCross
-    else if name == "msvcrt" then targetPackages.windows.mingw_w64 or windows.mingw_w64
+    else if name == "msvcrt" then
+      if targetPackages.hostPlatform.isMinGW
+      then
+        targetPackages.windows.mingw_w64 or windows.mingw_w64
+      else
+        # Real Windows headers + libs
+        (pkgs.buildEnv {
+          name = "windows-crt-combined";
+          extraOutputsToInstall = [ "out" "dev" ];
+          paths = with targetPackages.windows.sdks; [
+            crtDesktop
+            crtStore
+            ucrt
+            windowsSdkStoreAppLibs
+            windowsSdkDesktopLibs
+          ];
+          postBuild = ''
+            moveToOutput include "$dev"
+          '';
+        }).overrideAttrs (_: {
+          outputs = [ "out" "dev" ];
+        })
     else if stdenv.targetPlatform.useiOSPrebuilt then targetPackages.darwin.iosSdkPkgs.libraries or darwin.iosSdkPkgs.libraries
     else if name == "libSystem" then targetPackages.darwin.xcode
     else if name == "nblibc" then targetPackages.netbsdCross.libc
@@ -15876,7 +15897,9 @@ in
 
   libspnav = callPackage ../development/libraries/libspnav { };
 
-  libgsf = callPackage ../development/libraries/libgsf { };
+  libgsf = callPackage ../development/libraries/libgsf {
+    inherit (buildPackages) perl; # TODO figure out what is broken with splicing
+  };
 
   # GNU libc provides libiconv so systems with glibc don't need to build
   # libiconv separately. Additionally, Apple forked/repackaged libiconv so we
