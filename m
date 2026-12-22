From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages: fix Android cross-compilation
Date: Tue, 22 Dec 2026 02:46:52 +0000
Message-ID: <605825.patch.0a8424ae4328@nixpkgs.nixlore.dev>
In-Reply-To: <605825@nixpkgs.nixlore.dev>
References: <605825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605825/commits/0a8424ae4328ea4ab217ed1b04f4df4657038d0c
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222024652.sh_wd_MiIZeEOIzuppY45g9XQl6WR6CJ9Hcopc1PF74@z>

Fix the compiler-rt and libunwind bootstrap with Bionic and support
both shared and static builds.

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../llvm/common/compiler-rt/default.nix       | 25 +++++++++++++++++--
 .../llvm/common/libunwind/default.nix         |  5 ++++
 2 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index f9cbc0097e19..ee2a2e8fb9ff 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -13,6 +13,7 @@
   jq,
   libcxx,
   linuxHeaders,
+  bionic,
   freebsd,
   openbsd,
 
@@ -59,7 +60,9 @@ let
   haveLibcxx = stdenv.cc.libcxx != null;
   isDarwinStatic = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic;
   inherit (stdenv.hostPlatform) isMusl isAarch64 isWindows;
+  androidFromSource = stdenv.hostPlatform.isAndroid && !stdenv.hostPlatform.useAndroidPrebuilt;
   noSanitizers = !haveLibc || bareMetal || isMusl || isDarwinStatic || isWindows;
+  androidSanitizers = androidFromSource && !noSanitizers;
   havePython3 =
     # Python is not available for the following reasons:
     # static build on aarch64-darwin breaks with:
@@ -166,6 +169,11 @@ stdenv.mkDerivation (finalAttrs: {
         # Bootstrap headers must not propagate into libc++ consumers through pkgsStatic.
         "-idirafter ${lib.getDev openbsd.include}/include"
       ]
+      ++ lib.optionals (!haveLibc && androidFromSource) [
+        "-idirafter ${lib.getDev bionic}/include"
+      ]
+      # HWASan's -ffreestanding hides Bionic's SSIZE_MAX from its fortify headers.
+      ++ lib.optional androidSanitizers "-DSSIZE_MAX=LONG_MAX"
     );
 
     # Work around clang’s trying to invoke unprefixed-ld on Darwin when `-target` is passed.
@@ -198,7 +206,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (!haveLibc || bareMetal) [
     (lib.cmakeBool "COMPILER_RT_BUILD_PROFILE" false)
     (lib.cmakeBool "CMAKE_C_COMPILER_WORKS" true)
-    (lib.cmakeBool "COMPILER_RT_BAREMETAL_BUILD" true)
+    # Android needs emulated TLS when linking libc++abi.
+    (lib.cmakeBool "COMPILER_RT_BAREMETAL_BUILD" (!androidFromSource))
     (lib.cmakeFeature "CMAKE_SIZEOF_VOID_P" (toString (stdenv.hostPlatform.parsed.cpu.bits / 8)))
   ]
   ++ lib.optionals (!haveLibc || bareMetal || isDarwinStatic) [
@@ -209,6 +218,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals useLLVM [
     (lib.cmakeBool "COMPILER_RT_BUILD_BUILTINS" true)
+  ]
+  # Shared Android runtimes need real link checks for libpthread and librt.
+  ++ lib.optionals (useLLVM && (!androidSanitizers || stdenv.hostPlatform.isStatic)) [
     #https://stackoverflow.com/questions/53633705/cmake-the-c-compiler-is-not-able-to-compile-a-simple-test-program
     (lib.cmakeFeature "CMAKE_TRY_COMPILE_TARGET_TYPE" "STATIC_LIBRARY")
   ]
@@ -296,6 +308,14 @@ stdenv.mkDerivation (finalAttrs: {
         ''
       )
     )
+    # LLVM builds shared sanitizer runtimes even for static Android.
+    + lib.optionalString (androidSanitizers && stdenv.hostPlatform.isStatic) ''
+      substituteInPlace cmake/Modules/AddCompilerRT.cmake \
+        --replace-fail 'function(add_compiler_rt_runtime name type)' 'function(add_compiler_rt_runtime name type)
+          if(type STREQUAL "SHARED")
+            return()
+          endif()'
+    ''
     # codesign in sigtool doesn't support the various options used by the build
     # and is present in the bootstrap-tools. Removing find_program prevents the
     # build from trying to use it and failing.
@@ -319,7 +339,8 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString stdenv.hostPlatform.isMinGW ''
       ln -s $out/lib/*/libclang_rt.builtins.a $out/lib/libgcc.a
     ''
-    + lib.optionalString (useLLVM && stdenv.hostPlatform.isLinux) ''
+    # Android gets its startup files from Bionic.
+    + lib.optionalString (useLLVM && stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid) ''
       ln -s $out/lib/*/clang_rt.crtbegin-*.o $out/lib/crtbegin.o
       ln -s $out/lib/*/clang_rt.crtend-*.o $out/lib/crtend.o
       # Note the history of crt{begin,end}S in previous versions of llvm in nixpkg:
diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index 85213c55a14b..896c2030abb7 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -59,6 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  # Android Clang links libunwind by default, even when building libunwind itself.
+  env = lib.optionalAttrs (stdenv.hostPlatform.isAndroid && !stdenv.hostPlatform.useAndroidPrebuilt) {
+    NIX_CFLAGS_LINK = "--unwindlib=none";
+  };
+
   cmakeFlags = [
     (lib.cmakeBool "LIBUNWIND_ENABLE_SHARED" enableShared)
     (lib.cmakeFeature "LLVM_ENABLE_RUNTIMES" "libunwind")
