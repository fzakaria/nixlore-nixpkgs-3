From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/33] cudaPackages_13_5.cuda-samples: 13.0 -> 13.5
Date: Mon, 28 Dec 2026 03:58:37 +0000
Message-ID: <608339.patch.878b11211db9@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/878b11211db9a51ee36f59a400ec7cb2d1e7bd39
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035837.OQk8GlpJzoBV48wwSrsC5AKrLlCiFqFT9elL_uWQjLg@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../cuda-modules/packages/cuda-samples.nix    | 79 +++++++++++--------
 1 file changed, 46 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda-samples.nix b/pkgs/development/cuda-modules/packages/cuda-samples.nix
index 8725d317dc37..4c763c31b238 100644
--- a/pkgs/development/cuda-modules/packages/cuda-samples.nix
+++ b/pkgs/development/cuda-modules/packages/cuda-samples.nix
@@ -8,11 +8,13 @@
   cuda_cudart,
   cuda_nvcc,
   cuda_nvrtc,
+  cuda_tileiras,
   nvtx,
   cuda_profiler_api,
   cudaAtLeast,
   cudaNamePrefix,
   cudaOlder,
+  dlpack,
   fetchFromGitHub,
   flags,
   lib,
@@ -26,13 +28,22 @@
   libnvjitlink,
   libnvjpeg,
 }:
+let
+  samplesDir = if cudaAtLeast "13.5" then "cpp" else "Samples";
+in
 backendStdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "cuda-samples";
-  version = if cudaAtLeast "13" then "13.0" else "12.8";
+  version =
+    if cudaAtLeast "13.5" then
+      "13.5"
+    else if cudaAtLeast "13" then
+      "13.0"
+    else
+      "12.8";
 
   # We should be able to use samples from the latest version of CUDA
   # on most of the CUDA package sets we have.
@@ -42,6 +53,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     repo = "cuda-samples";
     tag = "v${finalAttrs.version}";
     hash = lib.getAttr finalAttrs.version {
+      "13.5" = "sha256-sGIYZKNqfsEkrqxvAyV6M7ukLKT7I2pzkTgX05UoQVM=";
       "13.0" = "sha256-bOcAE/OzOI6MWTh+bFZfq1en6Yawu+HI8W+xK+XaCqg=";
       "12.8" = "sha256-Ba0Fi0v/sQ+1iJ4mslgyIAE+oK5KO0lMoTQCC91vpiA=";
     };
@@ -53,7 +65,7 @@ backendStdenv.mkDerivation (finalAttrs: {
       samplesOlder = lib.versionOlder finalAttrs.version;
     in
     # https://github.com/NVIDIA/cuda-samples/issues/333
-    ''
+    lib.optionalString (samplesOlder "13.5") ''
       nixLog "removing sample 0_Introduction/UnifiedMemoryStreams which requires OpenMP support for CUDA"
       substituteInPlace \
         "$NIX_BUILD_TOP/$sourceRoot/Samples/0_Introduction/CMakeLists.txt" \
@@ -76,7 +88,7 @@ backendStdenv.mkDerivation (finalAttrs: {
           "\''${CUDAToolkit_BIN_DIR}/../include/cuda" \
           "${lib.getOutput "include" cccl}/include/cuda"
     ''
-    + lib.optionalString (samplesAtLeast "13") ''
+    + lib.optionalString (samplesAtLeast "13" && samplesOlder "13.5") ''
       nixLog "patching sample 0_Introduction/matrixMul_nvrtc"
       substituteInPlace \
         "$NIX_BUILD_TOP/$sourceRoot/Samples/0_Introduction/matrixMul_nvrtc/CMakeLists.txt" \
@@ -99,7 +111,7 @@ backendStdenv.mkDerivation (finalAttrs: {
       for sample in cdp{AdvancedQuicksort,BezierTessellation,Quadtree,SimplePrint,SimpleQuicksort}; do
         nixLog "removing sample 3_CUDA_Features/$sample which fails to link"
         substituteInPlace \
-          "$NIX_BUILD_TOP/$sourceRoot/Samples/3_CUDA_Features/CMakeLists.txt" \
+          "$NIX_BUILD_TOP/$sourceRoot/${samplesDir}/3_CUDA_Features/CMakeLists.txt" \
           --replace-fail \
             "add_subdirectory($sample)" \
             "# add_subdirectory($sample)"
@@ -114,22 +126,8 @@ backendStdenv.mkDerivation (finalAttrs: {
           "add_subdirectory(graphConditionalNodes)" \
           "# add_subdirectory(graphConditionalNodes)"
     ''
-    # CCCL 3.5 (CUDA 13.5) no longer includes thrust/tuple.h from the Thrust headers these samples include, so they
-    # fail with errors like `namespace "thrust" has no member "make_tuple"`.
-    + lib.optionalString (cudaAtLeast "13.5") ''
-      for file in \
-        2_Concepts_and_Techniques/particles/particleSystem_cuda.cu \
-        2_Concepts_and_Techniques/particles/particles_kernel_impl.cuh \
-        2_Concepts_and_Techniques/segmentationTreeThrust/segmentationTree.cu \
-        5_Domain_Specific/smokeParticles/ParticleSystem_cuda.cu \
-        5_Domain_Specific/smokeParticles/particles_kernel_device.cuh; do
-        nixLog "including thrust/tuple.h in Samples/$file"
-        sed -i '1i #include <thrust/tuple.h>' "$NIX_BUILD_TOP/$sourceRoot/Samples/$file"
-      done
-      unset -v file
-    ''
     # For some reason this sample requires a static library, which we don't propagate by default due to size.
-    + ''
+    + lib.optionalString (samplesOlder "13.5") ''
       nixLog "patching sample 4_CUDA_Libraries/simpleCUFFT_callback to use dynamic library"
       substituteInPlace \
         "$NIX_BUILD_TOP/$sourceRoot/Samples/4_CUDA_Libraries/simpleCUFFT_callback/CMakeLists.txt" \
@@ -171,13 +169,13 @@ backendStdenv.mkDerivation (finalAttrs: {
     + ''
       nixLog "removing samples 7_libNVVM which require a specific build of LLVM"
       substituteInPlace \
-        "$NIX_BUILD_TOP/$sourceRoot/Samples/CMakeLists.txt" \
+        "$NIX_BUILD_TOP/$sourceRoot/${samplesDir}/CMakeLists.txt" \
         --replace-fail \
           'add_subdirectory(7_libNVVM)' \
           '# add_subdirectory(7_libNVVM)'
     ''
     # Don't use hard-coded CUDA architectures
-    + ''
+    + lib.optionalString (samplesOlder "13.5") ''
       nixLog "patching CMakeLists.txt to use provided CUDA architectures"
       local path=""
       while IFS= read -r -d $'\0' path; do
@@ -189,13 +187,26 @@ backendStdenv.mkDerivation (finalAttrs: {
             '# set(CMAKE_CUDA_ARCHITECTURES'
       done < <(grep --files-with-matches --null "set(CMAKE_CUDA_ARCHITECTURES" --recursive "$NIX_BUILD_TOP/$sourceRoot")
       unset -v path
+    ''
+    + lib.optionalString (samplesAtLeast "13.5") ''
+      substituteInPlace \
+        cpp/4_CUDA_Libraries/randomFog/CMakeLists.txt \
+        cpp/5_Domain_Specific/{simpleVulkan,simpleVulkanMMAP,vulkanImageCUDA}/CMakeLists.txt \
+        --replace-fail 'file(READ "/etc/os-release" OS_RELEASE_CONTENTS)' 'set(OS_RELEASE_CONTENTS "")'
+
+      substituteInPlace "$NIX_BUILD_TOP/$sourceRoot/cmake/DetectCudaArch.cmake" \
+        --replace-fail \
+          'if(_arch IN_LIST _effective_archs)' \
+          'string(REGEX REPLACE "[af]$" "" _base_arch "''${_arch}")
+              if(_base_arch IN_LIST _effective_archs)'
     '';
 
   nativeBuildInputs = [
     autoAddDriverRunpath
     cmake
     cuda_nvcc
-  ];
+  ]
+  ++ lib.optionals (cudaAtLeast "13.5") [ cuda_tileiras ];
 
   buildInputs = [
     cccl
@@ -206,19 +217,21 @@ backendStdenv.mkDerivation (finalAttrs: {
     libcublas
     libcufft
     libcurand
-    libcusolver
-    libcusparse
-    libnpp
-    libnvjitlink
-    libnvjpeg
   ]
+  ++ lib.optionals (cudaOlder "13.5") [ libcusolver ]
+  ++ [ libcusparse ]
+  ++ lib.optionals (cudaOlder "13.5") [ libnpp ]
+  ++ [ libnvjitlink ]
+  ++ lib.optionals (cudaOlder "13.5") [ libnvjpeg ]
+  ++ lib.optionals (cudaAtLeast "13.5") [ dlpack ]
   ++ lib.optionals libcudla.meta.available [ libcudla ]
   ++ lib.optionals (cudaAtLeast "13") [ cuda_culibos ];
 
   cmakeFlags = [
     (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" flags.cmakeCudaArchitecturesString)
     (lib.cmakeBool "BUILD_TEGRA" backendStdenv.hasJetsonCudaCapability)
-  ];
+  ]
+  ++ lib.optionals (cudaAtLeast "13.5") [ (lib.cmakeBool "CPM_LOCAL_PACKAGES_ONLY" true) ];
 
   # TODO(@connorbaker):
   # For some reason, using the combined find command doesn't delete directories:
@@ -234,13 +247,13 @@ backendStdenv.mkDerivation (finalAttrs: {
 
     nixLog "deleting CMake related files"
 
-    find "$PWD/Samples" -type d -name CMakeFiles -exec rm -rf {} +
-    find "$PWD/Samples" -type f -name cmake_install.cmake -exec rm -rf {} +
-    find "$PWD/Samples" -type f -name Makefile -exec rm -rf {} +
+    find "$PWD/${samplesDir}" -type d -name CMakeFiles -exec rm -rf {} +
+    find "$PWD/${samplesDir}" -type f -name cmake_install.cmake -exec rm -rf {} +
+    find "$PWD/${samplesDir}" -type f -name Makefile -exec rm -rf {} +
 
-    nixLog "copying $PWD/Samples to $out/"
+    nixLog "copying $PWD/${samplesDir} to $out/"
     mkdir -p "$out"
-    cp -rv "$PWD/Samples"/* "$out/"
+    cp -rv "$PWD/${samplesDir}"/* "$out/"
 
     popd >/dev/null
 
