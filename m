From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: fix vulkan build by using shaderc sources from nixpkgs
Date: Mon, 21 Dec 2026 03:56:22 +0000
Message-ID: <605331.patch.53d41abf368a@nixpkgs.nixlore.dev>
In-Reply-To: <605331@nixpkgs.nixlore.dev>
References: <605331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331/commits/53d41abf368ad26fd0b4cadf239700329f1f5814
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now builds shaderc from source and downloads it, which fails in the
sandbox.

Assisted-by: Mistral Vibe with Mistral 5 Flash high (Mistral)
Assisted-by: Claude Code with Opus 5.5 medium (Anthropic)
Assisted-by: Claude Code with Opus 5.6 medium (Anthropic)
---
 pkgs/by-name/ll/llama-cpp/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 9c4881a03442..b48ce3017503 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -6,6 +6,7 @@
   ctestCheckHook,
   fetchFromGitHub,
   installShellFiles,
+  runCommand,
   stdenv,
 
   config,
@@ -46,10 +47,12 @@
   vulkanSupport ? false,
   rpcSupport ? false,
   openssl,
+  glslang,
   shaderc,
+  spirv-headers,
+  spirv-tools,
   vulkan-headers,
   vulkan-loader,
-  spirv-headers,
   ninja,
   nixosTests,
 }:
@@ -60,6 +63,14 @@ let
   buildNumber = "13368";
   buildCommit = "7b923e6";
 
+  # ggml-vulkan builds shaderc from source, laid out like utils/git-sync-deps would.
+  shadercSources = runCommand "llama-cpp-shaderc-sources" { } ''
+    cp -r --no-preserve=mode ${shaderc.src} $out
+    ln -s ${glslang.src} $out/third_party/glslang
+    ln -s ${spirv-tools.src} $out/third_party/spirv-tools
+    ln -s ${spirv-headers.src} $out/third_party/spirv-headers
+  '';
+
   # It's necessary to consistently use backendStdenv when building with CUDA support,
   # otherwise we get libstdc++ errors downstream.
   # cuda imposes an upper bound on the gcc version
@@ -133,9 +144,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     cudaPackages.cuda_nvcc
     autoAddDriverRunpath
   ]
-  # `glslc` is used at build time to compile the shaders
   ++ optionals vulkanSupport [
-    shaderc
+    # shaderc and its dependencies generate sources at build time
+    python3
   ];
 
   depsBuildBuild = optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
@@ -225,6 +236,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (cmakeFeature "CMAKE_C_FLAGS" "-D__ARM_FEATURE_DOTPROD=1")
     (cmakeBool "LLAMA_METAL_EMBED_LIBRARY" true)
   ]
+  ++ optionals vulkanSupport [
+    (cmakeFeature "GGML_VULKAN_SHADERC_SOURCE_DIR" shadercSources.outPath)
+  ]
   ++ optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     (cmakeFeature "HOST_CXX_COMPILER" (lib.getExe' buildCc "${buildCc.targetPrefix}c++"))
   ];
