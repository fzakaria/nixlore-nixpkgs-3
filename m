From: "fractuscontext" <106440141+fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fex: build DLLs for ARM64 Wine
Date: Wed, 02 Dec 2026 08:35:37 +0000
Message-ID: <596488.patch.582d20965f5a@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488/commits/582d20965f5ac3d8683ea41428dec1e27776f35c
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fex/package.nix | 133 +++++++++++++++++++++++++-------
 1 file changed, 107 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index e3a0c570c427..a0091c5526c0 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -2,6 +2,7 @@
   lib,
   llvmPackages,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   ninja,
   pkg-config,
@@ -28,11 +29,25 @@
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
+  inherit (llvmPackages) stdenv;
+  inherit (stdenv.hostPlatform) isLinux isWindows;
+
+  # The CMake target of the DLL that Wine loads on each Windows architecture:
+  # wow64fex runs 32-bit x86 programs, and arm64ecfex runs x86_64 ones
+  dll =
+    {
+      aarch64 = "wow64fex";
+      arm64ec = "arm64ecfex";
+    }
+    .${stdenv.hostPlatform.parsed.cpu.name};
+
   # Headers required to build the ThunkLibs subtree
   libForwardingInputs = lib.map lib.getInclude [
     alsa-lib
@@ -97,7 +112,7 @@ let
     set(CMAKE_CXX_FLAGS "''${CMAKE_CXX_FLAGS} ''${CLANG_FLAGS}")
   '';
 in
-llvmPackages.stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "fex";
   version = "2612.1";
 
@@ -107,7 +122,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     owner = "FEX-Emu";
     repo = "FEX";
     tag = "FEX-${finalAttrs.version}";
-    hash = "sha256-G9SwauE/EIPFmMRYfDWCbAFa2Wyaym0KVXHhOg1T3zU=";
+    hash = "sha256-KzPQs75FJk75du/e0U/A5U4vaYXOAXsp5F6O1t7Rx2k=";
 
     leaveDotGit = true;
     postFetch = ''
@@ -118,10 +133,13 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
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
@@ -133,10 +151,20 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  patches = [
+    # Fix a crash on macOS, which traps reads of CTR_EL0
+    (fetchpatch2 {
+      url = "https://github.com/FEX-Emu/FEX/commit/b328dc17c592e05fd0ffee95babecd2e001943e4.patch?full_index=1";
+      hash = "sha256-1KUVBamWOXDL4qtE69hZArwRS8q7oB3+LfLKMawPwNA=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace FEXCore/include/git_version.h.in \
       --replace-fail "@GIT_HASH_ARRAY@" "" \
       --replace-fail "@GIT_DESCRIBE_STRING@" "FEX-${finalAttrs.version}"
+  ''
+  + lib.optionalString isLinux ''
 
     substituteInPlace ThunkLibs/GuestLibs/CMakeLists.txt ThunkLibs/HostLibs/CMakeLists.txt \
       --replace-fail "/usr/include/libdrm" "${devRootFS}/include/libdrm" \
@@ -183,6 +211,9 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
+  ]
+  ++ lib.optional isWindows python3
+  ++ lib.optionals isLinux [
     pkg-config
     llvmPackages.bintools
     (python3.withPackages (
@@ -194,41 +225,67 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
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
+    (lib.cmakeFeature "CMAKE_DLLTOOL" "${stdenv.cc.targetPrefix}dlltool")
+    (lib.cmakeFeature "CMAKE_SHARED_LINKER_FLAGS_INIT" "-static -Wl,--file-alignment=4096,/mllvm:-align-loops=1")
+    # The DLLs link FEX's own CRT
+    (lib.cmakeFeature "CMAKE_C_STANDARD_LIBRARIES" "")
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD_LIBRARIES" "")
+    # CMake's C++20 module scan runs clang-scan-deps without cc-wrapper's include
+    # paths, and FEX uses no modules
+    (lib.cmakeBool "CMAKE_CXX_SCAN_FOR_MODULES" false)
+    (lib.cmakeBool "FMT_MODULE" false)
+    # Flags from FEX's .github/workflows/wine_build
+    (lib.cmakeBool "BUILD_TESTING" false)
+    (lib.cmakeBool "ENABLE_LTO" false)
+    (lib.cmakeBool "ENABLE_ASSERTIONS" false)
+    (lib.cmakeBool "ENABLE_JEMALLOC_GLIBC_ALLOC" false)
+    (lib.cmakeFeature "TUNE_ARCH" "generic")
+    (lib.cmakeFeature "TUNE_CPU" "none")
+    (lib.cmakeBool "RANGES_NATIVE" false)
   ];
 
+  ninjaFlags = if isWindows then [ dll ] else null;
+
   strictDeps = true;
+  __structuredAttrs = isWindows;
 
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
@@ -251,6 +308,17 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     "emitter_tests"
   ];
 
+  # `ninja install` would also build and install FEXOfflineCompiler and headers
+  installPhase =
+    if isWindows then
+      ''
+        runHook preInstall
+        install -Dm644 -t $out/lib/wine/aarch64-windows Bin/lib${dll}.dll
+        runHook postInstall
+      ''
+    else
+      null;
+
   # Avoid wrapping anything other than FEXConfig, since the wrapped executables
   # don't seem to work when registered as binfmts.
   dontWrapQtApps = true;
@@ -259,6 +327,14 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    # Both DLLs for ARM64 Wine, wherever Wine itself runs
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
@@ -268,15 +344,20 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "Fast usermode x86 and x86-64 emulator for Arm64 Linux";
+    description = "Fast usermode x86 and x86-64 emulator for Arm64 Linux and Wine";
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
