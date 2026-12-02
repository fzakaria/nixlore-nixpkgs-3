From: "fractuscontext" <106440141+fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fex: build DLLs for ARM64 Wine
Date: Wed, 02 Dec 2026 08:35:37 +0000
Message-ID: <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488/commits/30c23bcf21726b085c1a22c464045a7c0b4d2296
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fex/package.nix | 113 ++++++++++++++++++++++++--------
 1 file changed, 84 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index dfde9f43769a..f359e6fb09f5 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -2,7 +2,7 @@
   lib,
   llvmPackages,
   fetchFromGitHub,
-  fetchpatch,
+  fetchpatch2,
   cmake,
   ninja,
   pkg-config,
@@ -29,11 +29,24 @@
   libx11,
   xorgproto,
   libxcb,
-  withQt ? true,
+  withQt ? llvmPackages.stdenv.hostPlatform.isLinux,
   qt6,
+  windows,
+  symlinkJoin,
 }:
 
 let
+  inherit (llvmPackages.stdenv.hostPlatform) isLinux isWindows;
+
+  # Where FEX builds the DLL that Wine loads on each Windows architecture:
+  # WOW64 runs 32-bit x86 programs, and ARM64EC runs x86_64 ones
+  dllDir =
+    {
+      aarch64 = "Source/Windows/WOW64";
+      arm64ec = "Source/Windows/ARM64EC";
+    }
+    .${llvmPackages.stdenv.hostPlatform.parsed.cpu.name};
+
   # Headers required to build the ThunkLibs subtree
   libForwardingInputs = lib.map lib.getInclude [
     alsa-lib
@@ -108,7 +121,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     owner = "FEX-Emu";
     repo = "FEX";
     tag = "FEX-${finalAttrs.version}";
-    hash = "sha256-G9SwauE/EIPFmMRYfDWCbAFa2Wyaym0KVXHhOg1T3zU=";
+    hash = "sha256-KzPQs75FJk75du/e0U/A5U4vaYXOAXsp5F6O1t7Rx2k=";
 
     leaveDotGit = true;
     postFetch = ''
@@ -119,10 +132,13 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
       git submodule update --init --depth 1 \
         External/Vulkan-Headers \
         External/drm-headers \
+        External/fmt \
+        External/range-v3 \
         External/rpmalloc \
         External/jemalloc_glibc \
         External/vixl \
         External/unordered_dense \
+        External/xxhash \
         Source/Common/cpp-optparse
 
       find . -name .git -print0 | xargs -0 rm -rf
@@ -137,9 +153,14 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Fix compatibility with -D_TIME_BITS=64.
     # See: https://github.com/FEX-Emu/FEX/pull/6270
-    (fetchpatch {
-      url = "https://github.com/FEX-Emu/FEX/commit/d6e51956b4a89d79b63bd772347b02b7303034aa.patch";
-      hash = "sha256-2MHONuMZIF3zoIvpE/ui5gA3bq0ALAAFIGQAM1Ok8/I=";
+    (fetchpatch2 {
+      url = "https://github.com/FEX-Emu/FEX/commit/d6e51956b4a89d79b63bd772347b02b7303034aa.patch?full_index=1";
+      hash = "sha256-EFBVGYOhoenQraeMIMFsmGn1/l4WhRVW08N5rd3g1XY=";
+    })
+    # Fix crash on macOS due to CTR_EL0
+    (fetchpatch2 {
+      url = "https://github.com/FEX-Emu/FEX/commit/b328dc17c592e05fd0ffee95babecd2e001943e4.patch?full_index=1";
+      hash = "sha256-1KUVBamWOXDL4qtE69hZArwRS8q7oB3+LfLKMawPwNA=";
     })
   ];
 
@@ -147,6 +168,8 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     substituteInPlace FEXCore/include/git_version.h.in \
       --replace-fail "@GIT_HASH_ARRAY@" "" \
       --replace-fail "@GIT_DESCRIBE_STRING@" "FEX-${finalAttrs.version}"
+  ''
+  + lib.optionalString isLinux ''
 
     substituteInPlace ThunkLibs/GuestLibs/CMakeLists.txt ThunkLibs/HostLibs/CMakeLists.txt \
       --replace-fail "/usr/include/libdrm" "${devRootFS}/include/libdrm" \
@@ -193,6 +216,9 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
+  ]
+  ++ lib.optional isWindows python3
+  ++ lib.optionals isLinux [
     pkg-config
     llvmPackages.bintools
     (python3.withPackages (
@@ -204,41 +230,58 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withQt qt6.wrapQtAppsHook;
 
-  buildInputs = [
-    xxhash
-    fmt
-    libxml2
-    openssl
-    range-v3
-    pkgsCross64.buildPackages.clang
-    pkgsCross32.buildPackages.clang
-    libclang
-    libllvm
-  ]
-  ++ libForwardingInputs
-  ++ lib.optionals withQt [
-    qt6.qtbase
-    qt6.qtdeclarative
-  ];
+  buildInputs =
+    lib.optional isWindows windows.pthreads
+    ++ lib.optionals isLinux [
+      xxhash
+      fmt
+      libxml2
+      openssl
+      range-v3
+      pkgsCross64.buildPackages.clang
+      pkgsCross32.buildPackages.clang
+      libclang
+      libllvm
+    ]
+    ++ lib.optionals isLinux libForwardingInputs
+    ++ lib.optionals withQt [
+      qt6.qtbase
+      qt6.qtdeclarative
+    ];
 
   cmakeFlags = [
-    (lib.cmakeFeature "USE_LINKER" "lld")
     (lib.cmakeFeature "OVERRIDE_VERSION" finalAttrs.version)
+  ]
+  ++ lib.optionals isLinux [
+    (lib.cmakeFeature "USE_LINKER" "lld")
     (lib.cmakeBool "BUILD_THUNKS" true)
     (lib.cmakeBool "BUILD_FEXCONFIG" withQt)
     (lib.cmakeFeature "X86_32_TOOLCHAIN_FILE" "${toolchain32}")
     (lib.cmakeFeature "X86_64_TOOLCHAIN_FILE" "${toolchain}")
     (lib.cmakeFeature "X86_DEV_ROOTFS" "${devRootFS}")
+  ]
+  ++ lib.optionals isWindows [
+    (lib.cmakeFeature "CMAKE_SHARED_LINKER_FLAGS_INIT" "-static -Wl,--file-alignment=4096,/mllvm:-align-loops=1")
+    # Windows/DLLs don't use C++20 modules, skipping...
+    (lib.cmakeBool "CMAKE_CXX_SCAN_FOR_MODULES" false)
+    (lib.cmakeBool "ENABLE_LTO" false)
+    # The default detects the build machine's CPU, which fails on macOS
+    (lib.cmakeFeature "TUNE_CPU" "none")
   ];
 
+  # Only the DLL, without FEXOfflineCompiler and the headers
+  ninjaFlags = lib.optional isWindows "${dllDir}/all";
+  installTargets = if isWindows then [ "${dllDir}/install" ] else null;
+
   strictDeps = true;
+  __structuredAttrs = true;
 
   # Running the tests isn't supported on non-4K pagesize systems, but the build
   # itself doesn't require 4K pagesize. So, to avoid breaking the build, enable
   # checkPhase by default (so that the check inputs are included) and then
   # manually disable it if we're running on a non-4K pagesize system.
-  doCheck = true;
-  preConfigure = ''
+  doCheck = isLinux;
+  preConfigure = lib.optionalString isLinux ''
     if [ "$(getconf PAGESIZE)" != "4096" ]; then
       echo "Disabling checkPhase due to non-4K pagesize environment"
       unset doCheck
@@ -269,6 +312,13 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    dlls = symlinkJoin {
+      name = "fex-dlls-${finalAttrs.version}";
+      paths = [
+        pkgsCross.mingw-ucrt-aarch64.fex
+        pkgsCross.mingw-ucrt-arm64ec.fex
+      ];
+    };
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
@@ -278,15 +328,20 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "Fast usermode x86 and x86-64 emulator for Arm64 Linux";
+    description = "A fast usermode x86 and x86-64 emulator for Arm64";
     homepage = "https://fex-emu.com/";
     changelog = "https://github.com/FEX-Emu/FEX/releases/tag/FEX-${finalAttrs.version}";
-    platforms = [ "aarch64-linux" ];
+    platforms = [
+      "aarch64-linux"
+      "aarch64-windows"
+      "arm64ec-windows"
+    ];
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       andre4ik3
+      fractuscontext
       iedame
     ];
-    mainProgram = "FEXBash";
-  };
+  }
+  // lib.optionalAttrs isLinux { mainProgram = "FEXBash"; };
 })
