From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/67] rocmPackages_10.rccl: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:18 +0000
Message-ID: <598757.patch.9c08d43a7b87@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/9c08d43a7b87630628c7d8ae47c855b700c77848
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130518.LbGhC1ng95XpvZSEWM3x18oOs_DmMN7oUthXe7Hj9N0@z>

rocmPackages_10.mscclpp: removed for being ~2 years old and unused and
deprecated upstream as of 7.11

rccl test compiles drops ubsan flags. Compilation fails when they are
enabled with errors caused by missing includes. All the needed includes
are present in cmake they just get dropped when the ubsan flags were
set.
---
 pkgs/development/rocm-modules/10/default.nix  | 10 +++-
 .../rocm-modules/10/mscclpp/default.nix       | 60 -------------------
 .../rocm-modules/10/rccl/default.nix          | 46 +++++++-------
 .../10/rccl/fix_hw_reg_hw_id_gt_gfx10.patch   | 33 ----------
 4 files changed, 28 insertions(+), 121 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/10/mscclpp/default.nix
 delete mode 100644 pkgs/development/rocm-modules/10/rccl/fix_hw_reg_hw_id_gt_gfx10.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index ed941dca162e..ae6045209e95 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -121,9 +121,7 @@ let
 
       #rocfft = self.callPackage ./rocfft { };
 
-      #mscclpp = self.callPackage ./mscclpp { };
-
-      #rccl = self.callPackage ./rccl { };
+      rccl = self.callPackage ./rccl { };
 
       rocshmem = self.callPackage ./rocshmem { };
 
@@ -254,6 +252,12 @@ let
     ## legacy aliases ##
     // lib.optionalAttrs config.allowAliases {
 
+      mscclpp = throw ''
+        'mscclpp' has been removed as it was unused and last updated in 2024. The only consumer of this package 'rccl' default
+        disabled it's use during the rocm 7 release. The package is still actively developed and could be repackaged outside
+        rocmPackages.
+      ''; # Added 2026-10-22
+
       rocm-bandwidth-test = throw ''
         'rocm-bandwidth-test' has been removed as it is no longer maintained upstream. It is
         replaced by ROCm TransferBench or ROCm Validation Suite which bundles TransferBench.
diff --git a/pkgs/development/rocm-modules/10/mscclpp/default.nix b/pkgs/development/rocm-modules/10/mscclpp/default.nix
deleted file mode 100644
index b3d5bfa24c42..000000000000
--- a/pkgs/development/rocm-modules/10/mscclpp/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenv,
-  cmake,
-  clr,
-  numactl,
-  nlohmann_json,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mscclpp";
-  version = "0.5.2-unstable-2024-12-13";
-
-  src = fetchFromGitHub {
-    owner = "microsoft";
-    repo = "mscclpp";
-    rev = "ee75caf365a27b9ab7521cfdda220b55429e5c37";
-    hash = "sha256-/mi9T9T6OIVtJWN3YoEe9az/86rz7BrX537lqaEh3ig=";
-  };
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    clr
-    numactl
-  ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "gfx90a gfx941 gfx942" "gfx908 gfx90a gfx942 gfx1030 gfx1100"
-  '';
-
-  cmakeFlags = [
-    (lib.cmakeBool "MSCCLPP_BYPASS_GPU_CHECK" true)
-    (lib.cmakeBool "MSCCLPP_USE_ROCM" true)
-    (lib.cmakeBool "MSCCLPP_BUILD_TESTS" false)
-    (lib.cmakeFeature "GPU_TARGETS" "gfx908;gfx90a;gfx942;gfx1030;gfx1100")
-    (lib.cmakeFeature "AMDGPU_TARGETS" "gfx908;gfx90a;gfx942;gfx1030;gfx1100")
-    (lib.cmakeBool "MSCCLPP_BUILD_APPS_NCCL" true)
-    (lib.cmakeBool "MSCCLPP_BUILD_PYTHON_BINDINGS" false)
-    (lib.cmakeBool "FETCHCONTENT_QUIET" false)
-    (lib.cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json.src}")
-  ];
-
-  env.ROCM_PATH = clr;
-
-  meta = {
-    description = "GPU-driven communication stack for scalable AI applications";
-    homepage = "https://github.com/microsoft/mscclpp";
-    license = lib.licenses.mit;
-    teams = [ lib.teams.rocm ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/development/rocm-modules/10/rccl/default.nix b/pkgs/development/rocm-modules/10/rccl/default.nix
index 1dbcd0c84945..46019b1f2b3d 100644
--- a/pkgs/development/rocm-modules/10/rccl/default.nix
+++ b/pkgs/development/rocm-modules/10/rccl/default.nix
@@ -9,7 +9,6 @@
   rocm-core,
   pkg-config,
   clr,
-  mscclpp,
   perl,
   hipify,
   python3,
@@ -28,10 +27,11 @@
 
 let
   useAsan = buildTests;
-  useUbsan = buildTests;
-  san = lib.optionalString (useAsan || useUbsan) (
-    "-fno-gpu-sanitize -fsanitize=undefined "
-    + (lib.optionalString useAsan "-fsanitize=address -shared-libsan ")
+  san = toString (
+    lib.optionals useAsan [
+      "-fsanitize=address"
+      "-shared-libsan"
+    ]
   );
 in
 # Note: we can't properly test or make use of multi-node collective ops
@@ -40,7 +40,7 @@ in
 # infiniband ib_peer_mem support isn't in the mainline kernel but is carried by some distros
 stdenv.mkDerivation (finalAttrs: {
   pname = "rccl${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -51,15 +51,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./rccl-test-missing-iomanip.diff
-    ./fix_hw_reg_hw_id_gt_gfx10.patch
   ];
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "rccl";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-A1IQYIDWqu3JLiPQ70G52s1/0ZweQxFlgMUH81qJWmU=";
+    repo = "rocm-systems";
+    tag = "therock-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rccl"
+      "shared"
+    ];
+    hash = "sha256-jiOLmJC+WeJnnxOVlTfEHvV8+ApygUW5Crtx4lBX6Xg=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rccl";
 
   requiredSystemFeatures = [ "big-parallel" ]; # Very resource intensive LTO
 
@@ -81,7 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
     roctracer
     rocprofiler
     rocprofiler-register
-    mscclpp
   ]
   ++ lib.optionals buildTests [
     chrpath
@@ -94,11 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_CXX_COMPILER=${clr}/bin/amdclang++"
     "-DROCM_PATCH_VERSION=${rocm-core.ROCM_LIBPATCH_VERSION}"
     "-DROCM_VERSION=${rocm-core.ROCM_LIBPATCH_VERSION}"
-    "-DBUILD_BFD=OFF" # Can't get it to detect bfd.h
-    "-DENABLE_MSCCL_KERNEL=ON"
-    # FIXME: this is still running a download because if(NOT mscclpp_nccl_FOUND) is commented out T_T
-    "-DENABLE_MSCCLPP=OFF"
-    #"-DMSCCLPP_ROOT=${mscclpp}"
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
     "-DCMAKE_INSTALL_BINDIR=bin"
@@ -106,8 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
   ]
   ++ lib.optionals (gpuTargets != [ ]) [
-    # AMD can't make up their minds and keep changing which one is used in different projects.
-    "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
     "-DGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
   ]
   ++ lib.optionals buildTests [
@@ -116,15 +112,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   # -O2 and -fno-strict-aliasing due to UB issues in RCCL :c
   # Reported upstream
-  env.CFLAGS = "-I${clr}/include -I${roctracer}/include -O2 -fno-strict-aliasing ${san}-fno-omit-frame-pointer -momit-leaf-frame-pointer";
-  env.CXXFLAGS = "-I${clr}/include -I${roctracer}/include -O2 -fno-strict-aliasing ${san}-fno-omit-frame-pointer -momit-leaf-frame-pointer";
+  env.CFLAGS = "-I${clr}/include -I${roctracer}/include -O2 -fno-strict-aliasing -fno-omit-frame-pointer -momit-leaf-frame-pointer ${san}";
+  env.CXXFLAGS = "-I${clr}/include -I${roctracer}/include -O2 -fno-strict-aliasing -fno-omit-frame-pointer -momit-leaf-frame-pointer ${san}";
   env.LDFLAGS = "${san}";
   postPatch = ''
     patchShebangs src tools
-    substituteInPlace CMakeLists.txt \
-      --replace-fail '${"\${HOST_OS_ID}"}' '"ubuntu"' \
-      --replace-fail 'target_include_directories(rccl PRIVATE ''${ROCM_SMI_INCLUDE_DIR})' \
-      'target_include_directories(rccl PRIVATE ''${ROCM_SMI_INCLUDE_DIRS})'
+    ${lib.optionalString buildTests ''
+      substituteInPlace test/CMakeLists.txt \
+        --replace-fail '${"\${HOST_OS_ID}"}' '"ubuntu"'
+    ''}
   '';
 
   postInstall =
@@ -141,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # This package with sanitizers + manual integration test binaries built
   # must be ran manually
-  passthru.tests.rccl = rccl.override {
+  passthru.tests.rcclTested = rccl.override {
     buildTests = true;
   };
 
diff --git a/pkgs/development/rocm-modules/10/rccl/fix_hw_reg_hw_id_gt_gfx10.patch b/pkgs/development/rocm-modules/10/rccl/fix_hw_reg_hw_id_gt_gfx10.patch
deleted file mode 100644
index c69000814a8a..000000000000
--- a/pkgs/development/rocm-modules/10/rccl/fix_hw_reg_hw_id_gt_gfx10.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-fix: __trace_hwreg should use HW_REG_HW_ID1 for all gfx10/11/12
-diff --git a/src/device/common.h b/src/device/common.h
-index c6c61021..742885f4 100644
---- a/src/device/common.h
-+++ b/src/device/common.h
-@@ -26,8 +26,9 @@
-   { __atomic_store_n((DST), (SRC), __ATOMIC_SEQ_CST); }
- #endif
- 
--#if defined(__gfx1100__) || defined(__gfx1101__) || defined(__gfx1102__) || defined(__gfx1200__) || defined(__gfx1201__)
--#define __trace_hwreg()
-+#if defined(__GFX10__) || defined(__GFX11__) || defined(__GFX12__)
-+#define __trace_hwreg() \
-+  asm volatile ("s_getreg_b32 %0, hwreg(HW_REG_HW_ID1)" : "=s" (collTrace->data_0));
- #else
- #define __trace_hwreg() \
-   asm volatile ("s_getreg_b32 %0, hwreg(HW_REG_HW_ID)" : "=s" (collTrace->data_0));
-diff --git a/tools/JitterBench/Common.hpp b/tools/JitterBench/Common.hpp
-index bad12a1b..b59856a8 100644
---- a/tools/JitterBench/Common.hpp
-+++ b/tools/JitterBench/Common.hpp
-@@ -43,9 +43,9 @@ THE SOFTWARE.
- #endif
- 
- // Macro for collecting HW_REG_HW_ID
--#if defined(__gfx1100__) || defined(__gfx1101__) || defined(__gfx1102__) || defined(__NVCC__)
-+#if defined(__GFX10__) || defined(__GFX11__) || defined(__GFX12__)
- #define GetHwId(val) \
--  val = 0
-+  asm volatile ("s_getreg_b32 %0, hwreg(HW_REG_HW_ID1)" : "=s" (val));
- #else
- #define GetHwId(val) \
-   asm volatile ("s_getreg_b32 %0, hwreg(HW_REG_HW_ID)" : "=s" (val));
