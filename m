From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/33] cudaPackages_13_5.cuvs: 26.08.01 -> 26.10.00
Date: Mon, 28 Dec 2026 03:58:43 +0000
Message-ID: <608339.patch.3630d706767c@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/3630d706767cc342e9fc7d9fa48f7b4723883073
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035843.uAUyz_lqrYR9u9zObu-uuEUOldMPiEbP2aiIh7453lI@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../cuda-modules/packages/cuvs/kvikio.nix     | 98 +++++++++++++++++++
 .../cuda-modules/packages/cuvs/package.nix    | 58 ++++++++---
 2 files changed, 145 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/packages/cuvs/kvikio.nix

diff --git a/pkgs/development/cuda-modules/packages/cuvs/kvikio.nix b/pkgs/development/cuda-modules/packages/cuvs/kvikio.nix
new file mode 100644
index 000000000000..4d538740af09
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuvs/kvikio.nix
@@ -0,0 +1,98 @@
+{
+  addDriverRunpath,
+  autoAddCudaCompatRunpath,
+  autoAddDriverRunpath,
+  backendStdenv,
+  cmake,
+  cuda_compat,
+  cuda_cudart,
+  cuda_nvcc,
+  cudaNamePrefix,
+  fetchFromGitHub,
+  gtest,
+  lib,
+  libcufile,
+  ninja,
+  nvtx,
+  rapids-cmake,
+  rapids-logger,
+  doCheck,
+}:
+let
+  threadPool = fetchFromGitHub {
+    owner = "bshoshany";
+    repo = "thread-pool";
+    rev = "097aa718f25d44315cadb80b407144ad455ee4f9";
+    hash = "sha256-zhRFEmPYNFLqQCfvdAaG5VBNle9Qm8FepIIIrT9sh88=";
+  };
+in
+backendStdenv.mkDerivation (finalAttrs: {
+  name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
+  pname = "kvikio";
+  version = "26.10.00";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "rapidsai";
+    repo = "kvikio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4IYNm1l9mp5KUZNSAM2Z3z7eY2fXdn79pK+9Doq6bK0=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/cpp";
+
+  nativeBuildInputs = [
+    autoAddDriverRunpath
+    cmake
+    cuda_nvcc
+    ninja
+    rapids-cmake
+  ]
+  ++ lib.optional autoAddCudaCompatRunpath.enableHook autoAddCudaCompatRunpath;
+
+  propagatedBuildInputs = [
+    cuda_cudart
+    libcufile
+    nvtx
+    rapids-logger
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "KvikIO_BUILD_EXAMPLES" false)
+    (lib.cmakeBool "KvikIO_BUILD_NSYS_PLUGIN" false)
+    (lib.cmakeBool "KvikIO_REMOTE_SUPPORT" false)
+    (lib.cmakeBool "KvikIO_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeFeature "CPM_GTest_SOURCE" gtest.src.outPath)
+    (lib.cmakeFeature "CPM_bs_thread_pool_SOURCE" threadPool.outPath)
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+  ];
+
+  inherit doCheck;
+  requiredSystemFeatures = lib.optional doCheck "cuda";
+
+  preCheck = lib.optionalString finalAttrs.finalPackage.doCheck ''
+    export LD_LIBRARY_PATH="${lib.optionalString autoAddCudaCompatRunpath.enableHook "${cuda_compat}/compat:"}${addDriverRunpath.driverLink}/lib:${lib.getLib libcufile}/lib"
+  '';
+
+  postFixup = ''
+    patchelf --add-rpath "${lib.getLib libcufile}/lib" "$out/lib/libkvikio.so"
+  '';
+
+  meta = {
+    description = "High Performance File IO";
+    homepage = "https://github.com/rapidsai/kvikio";
+    changelog = "https://github.com/rapidsai/kvikio/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    teams = [ lib.teams.cuda ];
+  };
+})
diff --git a/pkgs/development/cuda-modules/packages/cuvs/package.nix b/pkgs/development/cuda-modules/packages/cuvs/package.nix
index 23689d8b4573..f311d68e94a0 100644
--- a/pkgs/development/cuda-modules/packages/cuvs/package.nix
+++ b/pkgs/development/cuda-modules/packages/cuvs/package.nix
@@ -2,6 +2,7 @@
   _cuda,
   addDriverRunpath,
   backendStdenv,
+  callPackage,
   cmake,
   ctestCheckHook,
   cuco,
@@ -9,10 +10,8 @@
   cuda_nvcc,
   cuda_nvrtc,
   cuda_profiler_api,
-  cudaAtLeast,
   cudaMajorMinorVersion,
   cudaNamePrefix,
-  cudaOlder,
   cutlass,
   dlpack,
   fetchFromGitHub,
@@ -31,11 +30,23 @@
   raft,
   rapids-cmake,
   testers,
+  writableTmpDirAsHomeHook,
+  writeText,
+  zstd,
 }:
+let
+  useRapids2610 = cudaMajorMinorVersion == "13.5";
+  rtcx = fetchFromGitHub {
+    owner = "rapidsai";
+    repo = "librtcx";
+    rev = "a9f63f8cdd4b0b41a2d88a9f705576a61b4222ec";
+    hash = "sha256-c/aN2sOrZzlLSpXKwYV2Z1afZMyPD9Uwx7+0Z3j5KYo=";
+  };
+in
 backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "cuvs";
-  version = "26.08.01";
+  version = if useRapids2610 then "26.10.00" else "26.08.01";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -44,12 +55,24 @@ backendStdenv.mkDerivation (finalAttrs: {
     owner = "NVIDIA";
     repo = "cuvs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lIvQvobGtukxntT4Iqp4M20I3/NTgWJYBze/SUUqyL0=";
+    hash = lib.getAttr finalAttrs.version {
+      "26.10.00" = "sha256-PqCu4a83ZsBXoLMSUiZKZeeL0GMjRJlyeJKcxtjgerY=";
+      "26.08.01" = "sha256-lIvQvobGtukxntT4Iqp4M20I3/NTgWJYBze/SUUqyL0=";
+    };
   };
 
   patches = [
     # nvcc 13.4 + GCC 16 cannot compile a kernel taking std::optional by value
-    ./pq-kernel-no-optional-arg.patch
+    (
+      if useRapids2610 then
+        writeText "pq-kernel-no-optional-arg.patch" (
+          builtins.replaceStrings [ "stream>>>" ] [ "stream.get()>>>" ] (
+            builtins.readFile ./pq-kernel-no-optional-arg.patch
+          )
+        )
+      else
+        ./pq-kernel-no-optional-arg.patch
+    )
   ];
 
   sourceRoot = "${finalAttrs.src.name}/cpp";
@@ -59,9 +82,12 @@ backendStdenv.mkDerivation (finalAttrs: {
     cuda_nvcc
     gitMinimal
     ninja
-    python3
+    (
+      if useRapids2610 then python3.pythonOnBuildForHost.withPackages (ps: [ ps.cuda-tile ]) else python3
+    )
     rapids-cmake
-  ];
+  ]
+  ++ lib.optional useRapids2610 writableTmpDirAsHomeHook;
 
   buildInputs = [
     cuda_cudart
@@ -78,7 +104,10 @@ backendStdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [
     raft
-  ];
+  ]
+  ++ lib.optional useRapids2610 (
+    callPackage ./kvikio.nix { inherit (finalAttrs.finalPackage) doCheck; }
+  );
 
   cmakeFlags = [
     (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" flags.cmakeCudaArchitecturesString)
@@ -90,6 +119,10 @@ backendStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_CAGRA_HNSWLIB" false)
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
     (lib.cmakeFeature "CPM_GTest_SOURCE" gtest.src.outPath)
+  ]
+  ++ lib.optionals useRapids2610 [
+    (lib.cmakeFeature "CPM_rtcx_SOURCE" rtcx.outPath)
+    (lib.cmakeFeature "CPM_zstd_SOURCE" zstd.src.outPath)
   ];
 
   env = {
@@ -147,9 +180,11 @@ backendStdenv.mkDerivation (finalAttrs: {
     };
     platformAssertions = [
       {
-        # rapids-cmake 26.08 finds CCCL with `EXACT`, so the CCCL 3.5.0 shipped with CUDA 13.5 is rejected.
-        message = "RAPIDS 26.08 requires CCCL 3.4.3, shipped with CUDA 13.4 (found ${cudaMajorMinorVersion})";
-        assertion = cudaAtLeast "13.4" && cudaOlder "13.5";
+        message = "RAPIDS requires CUDA 13.4 (CCCL 3.4.3) or 13.5 (CCCL 3.5.0) (found ${cudaMajorMinorVersion})";
+        assertion = lib.elem cudaMajorMinorVersion [
+          "13.4"
+          "13.5"
+        ];
       }
       # https://docs.rapids.ai/install#system-req
       {
@@ -169,6 +204,7 @@ backendStdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
     ];
     badPlatforms = _cuda.lib._mkMetaBadPlatforms finalAttrs;
+    broken = useRapids2610 && python3.pythonOnBuildForHost.pkgs.cuda-tile.meta.broken;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
     teams = [ lib.teams.cuda ];
     cmakeConfigModules = [ "cuvs" ];
