From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llama-cpp: fix vulkan build with prefetch shaderc deps
Date: Mon, 21 Dec 2026 03:56:22 +0000
Message-ID: <605331.patch.8ca15565be41@nixpkgs.nixlore.dev>
In-Reply-To: <605331@nixpkgs.nixlore.dev>
References: <605331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331/commits/8ca15565be41860d17b9ff78c23c6c5a569f14fb
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221035622.igfABUD_ai6uneLzwU3_jb3q70HIYO5t0rbG-94RuzM@z>

Upstream now fetches shaderc over the network via ExternalProject+FetchContent.
This can be avoided with GGML_VULKAN_SHADERC_SOURCE_DIR and prefetch.

Assisted-by: Mistral Vibe with Mistral 5 Flash high (Mistral)
---
 pkgs/by-name/ll/llama-cpp/package.nix | 43 +++++++++++++++++++++++----
 1 file changed, 38 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 9c4881a03442..436bd7b627e1 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -6,6 +6,7 @@
   ctestCheckHook,
   fetchFromGitHub,
   installShellFiles,
+  runCommand,
   stdenv,
 
   config,
@@ -46,7 +47,6 @@
   vulkanSupport ? false,
   rpcSupport ? false,
   openssl,
-  shaderc,
   vulkan-headers,
   vulkan-loader,
   spirv-headers,
@@ -60,6 +60,40 @@ let
   buildNumber = "13368";
   buildCommit = "7b923e6";
 
+  # Refs pinned in upstream ggml/src/ggml-vulkan/cmake/shaderc/sources.json
+  shadercSrc = fetchFromGitHub {
+    owner = "google";
+    repo = "shaderc";
+    rev = "b64fd42c4a2a9d501c47aca5d3571f7673a5e9cc";
+    hash = "sha256-T9+bpLgBQc3XmyMKL3l2Us6ZJ2d7LZJL/FpSCgA3OfE=";
+  };
+  glslangSrc = fetchFromGitHub {
+    owner = "KhronosGroup";
+    repo = "glslang";
+    rev = "e1b562a8bed273a02f30b59b66a5d499793cede5";
+    hash = "sha256-Dg51nelPWj19Ug1Eo2NFerDoSxEB0mo8VWsRWkNgcn8=";
+  };
+  spirvToolsSrc = fetchFromGitHub {
+    owner = "KhronosGroup";
+    repo = "SPIRV-Tools";
+    rev = "ef96ed763b43b59b33b31b362f09a02b729fa1c9";
+    hash = "sha256-EYMtZe3gcskWKgJ1VTS89poc/RyuzmcnJiOys5qfrwU=";
+  };
+  spirvHeadersSrc = fetchFromGitHub {
+    owner = "KhronosGroup";
+    repo = "SPIRV-Headers";
+    rev = "04fd3caa1e8267e4d95c806cad901181728e1006";
+    hash = "sha256-RFOwYoGsiGKwUWQqhq2cruLM5oZZPALShn2cR7aUwGw=";
+  };
+  shadercDeps = runCommand "llama-cpp-shaderc-deps" { } ''
+    mkdir -p $out/third_party
+    cp -r ${shadercSrc}/* $out/
+    chmod -R +w $out
+    ln -s ${glslangSrc} $out/third_party/glslang
+    ln -s ${spirvToolsSrc} $out/third_party/spirv-tools
+    ln -s ${spirvHeadersSrc} $out/third_party/spirv-headers
+  '';
+
   # It's necessary to consistently use backendStdenv when building with CUDA support,
   # otherwise we get libstdc++ errors downstream.
   # cuda imposes an upper bound on the gcc version
@@ -132,10 +166,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ++ optionals cudaSupport [
     cudaPackages.cuda_nvcc
     autoAddDriverRunpath
-  ]
-  # `glslc` is used at build time to compile the shaders
-  ++ optionals vulkanSupport [
-    shaderc
   ];
 
   depsBuildBuild = optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
@@ -225,6 +255,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (cmakeFeature "CMAKE_C_FLAGS" "-D__ARM_FEATURE_DOTPROD=1")
     (cmakeBool "LLAMA_METAL_EMBED_LIBRARY" true)
   ]
+  ++ optionals vulkanSupport [
+    (cmakeFeature "GGML_VULKAN_SHADERC_SOURCE_DIR" shadercDeps.outPath)
+  ]
   ++ optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     (cmakeFeature "HOST_CXX_COMPILER" (lib.getExe' buildCc "${buildCc.targetPrefix}c++"))
   ];
