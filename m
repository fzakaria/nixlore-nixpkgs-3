From: "Eamon Caton" <eamon@cy2sec.comm.eng.osaka-u.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: fetch prebuilt MLX binaries to enable on Darwin
Date: Sun, 27 Dec 2026 07:25:11 +0000
Message-ID: <607944.patch.76400a467b30@nixpkgs.nixlore.dev>
In-Reply-To: <607944@nixpkgs.nixlore.dev>
References: <607944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607944/commits/76400a467b30ae5f3d3a04a8974fbf48e2871edf
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 22 +++++++++++++++++++++-
 pkgs/by-name/ol/ollama/update.sh   |  5 +++++
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 9b47c5393acf..f45cec5a3d5f 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildGoModule,
+  fetchurl,
   fetchFromGitHub,
   buildEnv,
   makeBinaryWrapper,
@@ -37,6 +38,8 @@
   config,
   # one of `[ null false "rocm" "cuda" "vulkan" ]`
   acceleration ? null,
+  # Include prebuilt MLX Metal runtime from upstream (see `mlxPayload`'s comment)
+  enableMlx ? stdenv.hostPlatform.isDarwin,
 }:
 
 assert builtins.elem acceleration [
@@ -334,8 +337,14 @@ goBuild (finalAttrs: {
   postInstall = ''
     mkdir -p $out/lib
     cp -r build/lib/ollama $out/lib/
+  ''
+  + lib.optionalString enableMlx ''
+    tar -xzf ${finalAttrs.passthru.mlxPayload} -C $out/lib/ollama \
+      --exclude='._*' --wildcards 'mlx_metal_v*' 'MLX*_LICENSE'
   '';
 
+  stripExclude = lib.optionals enableMlx [ "lib/ollama/mlx_metal_v*" ];
+
   postFixup =
     # expose runtime libraries necessary to use the gpu
     lib.optionalString (enableRocm || enableCuda) ''
@@ -376,6 +385,13 @@ goBuild (finalAttrs: {
 
   passthru = {
     inherit llamaCppSrc llamaCppVersion;
+    # Nix doesn't have access to Apple's proprietary Metal compiler in the sandbox, but Ollama's
+    # builds have compiled artifacts from it and they use them in their CI, so MLX support
+    # can be similarly enabled for Nix here
+    mlxPayload = fetchurl {
+      url = "https://github.com/ollama/ollama/releases/download/v${finalAttrs.version}/ollama-darwin.tgz";
+      hash = "sha256-k5gpTGdZWcvg4BqodoLcAe/TajjTB+qnzhukuuBAqzx=";
+    };
     tests = {
       inherit ollama;
     }
@@ -399,7 +415,11 @@ goBuild (finalAttrs: {
       + lib.optionalString vulkanRequested ", using Vulkan for generic GPU acceleration";
     homepage = "https://github.com/ollama/ollama";
     changelog = "https://github.com/ollama/ollama/releases/tag/v${finalAttrs.version}";
-    license = licenses.mit;
+    license = [ licenses.mit ] ++ lib.optional enableMlx licenses.asl20; # xgrammar
+    sourceProvenance = [
+      lib.sourceTypes.fromSource
+    ]
+    ++ lib.optional enableMlx lib.sourceTypes.binaryNativeCode;
     platforms =
       if (rocmRequested || cudaRequested || vulkanRequested) then platforms.linux else platforms.unix;
     mainProgram = "ollama";
diff --git a/pkgs/by-name/ol/ollama/update.sh b/pkgs/by-name/ol/ollama/update.sh
index 1e8dc5b87c0d..67ab441e48f8 100755
--- a/pkgs/by-name/ol/ollama/update.sh
+++ b/pkgs/by-name/ol/ollama/update.sh
@@ -19,3 +19,8 @@ update-source-version ollama "$llama_cpp_version" \
   --version-key=llamaCppVersion
 
 nix-update ollama --version=skip
+
+ollama_version=$(nix-instantiate --eval --raw -A ollama.version)
+update-source-version ollama "$ollama_version" \
+  --source-key=mlxPayload \
+  --ignore-same-version
