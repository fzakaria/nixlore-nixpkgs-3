From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/67] rocmPackages_10.rocshmem: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:16 +0000
Message-ID: <598757.patch.b5c58ce98d06@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/b5c58ce98d06f251d9721fe6d65c911ff8f615c1
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130516.EyjJ7RVXLhbAsCw0aNs_AkGDwrpBibPF1Tqvzo0tvtE@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  2 +-
 .../rocm-modules/10/rocshmem/default.nix      | 37 +++++++++++++++----
 .../10/rocshmem/fix-clang-include-path.patch  | 12 ++++++
 3 files changed, 43 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/10/rocshmem/fix-clang-include-path.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 3aa7fdf861d2..b3e0bf266ef5 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -125,7 +125,7 @@ let
 
       #rccl = self.callPackage ./rccl { };
 
-      #rocshmem = self.callPackage ./rocshmem { };
+      rocshmem = self.callPackage ./rocshmem { };
 
       hipcub = self.callPackage ./hipcub { };
 
diff --git a/pkgs/development/rocm-modules/10/rocshmem/default.nix b/pkgs/development/rocm-modules/10/rocshmem/default.nix
index 33c8f4cce5a4..922829880848 100644
--- a/pkgs/development/rocm-modules/10/rocshmem/default.nix
+++ b/pkgs/development/rocm-modules/10/rocshmem/default.nix
@@ -7,33 +7,56 @@
   rocm-cmake,
   rocm-core,
   rocm-runtime,
+  rocprofiler-register,
+  amdsmi,
   clr,
   mpi,
+  symlinkJoin,
   useMpi ? true,
   useReverseOffload ? useMpi,
   buildExamples ? false,
   gpuTargets ? (clr.localGpuTargets or [ ]),
 }:
 
+
+let
+  rocm-path = symlinkJoin {
+    name = "rocm-merged";
+    paths = [
+      clr
+      rocm-runtime
+    ];
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocshmem${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "rocSHMEM";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-7TiUABwCVPvosoLdR8zN+QGiX+OD7iD+HKMLnGMmRYA=";
+    repo = "rocm-systems";
+    tag = "therock-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocshmem"
+      "shared"
+    ];
+    hash = "sha256-KkMtpW1OYqTp4p+d/Z27PCVM4T4oAOtAPk3uqTxFRJA=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocshmem";
+
+  patches = [
+    ./fix-clang-include-path.patch
+  ];
 
   nativeBuildInputs = [
     cmake
     rocm-cmake
-    clr
+    rocm-path
   ];
 
   buildInputs = [
-    rocm-runtime
+    rocprofiler-register
+    amdsmi
   ]
   ++ lib.optionals useMpi [
     mpi
@@ -42,8 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "CMAKE_POSITION_INDEPENDENT_CODE" true)
     (lib.cmakeFeature "CMAKE_CXX_COMPILER" "hipcc")
-    (lib.cmakeFeature "ROCM_PATH" "${clr}")
     (lib.cmakeFeature "ROCM_VERSION" rocm-core.ROCM_LIBPATCH_VERSION)
+    (lib.cmakeFeature "ROCM_PATH" "${rocm-path}")
     (lib.cmakeBool "USE_IPC" true)
     (lib.cmakeBool "USE_RO" useReverseOffload)
     (lib.cmakeBool "USE_SINGLE_NODE" (!useMpi))
diff --git a/pkgs/development/rocm-modules/10/rocshmem/fix-clang-include-path.patch b/pkgs/development/rocm-modules/10/rocshmem/fix-clang-include-path.patch
new file mode 100644
index 000000000000..377c9aa96430
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocshmem/fix-clang-include-path.patch
@@ -0,0 +1,12 @@
+diff --git a/cmake/DeviceBitcode.cmake b/cmake/DeviceBitcode.cmake
+index f278f1b6bf8..979abba6a51 100644
+--- a/cmake/DeviceBitcode.cmake
++++ b/cmake/DeviceBitcode.cmake
+@@ -111,6 +111,7 @@ set(BITCODE_COMPILE_FLAGS_BASE
+     -fvisibility=default
+     -O3
+     -Xclang -mcode-object-version=none
++    -I${ROCM_PATH}/include
+     -I${CMAKE_CURRENT_SOURCE_DIR}/include/rocshmem
+     -I${CMAKE_CURRENT_SOURCE_DIR}/include
+     -I${CMAKE_CURRENT_SOURCE_DIR}/src
