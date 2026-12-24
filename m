From: "0y2k" <0x0y2k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: Pass appropriate cmake flags into internal llama-cpp
Date: Thu, 24 Dec 2026 02:55:51 +0000
Message-ID: <606755.patch.c914cdbfe297@nixpkgs.nixlore.dev>
In-Reply-To: <606755@nixpkgs.nixlore.dev>
References: <606755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606755/commits/c914cdbfe297e9432abc2c26a2a48d900af48eb9
X-GitHub-Login: 0y2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 70 +++++++++++++++++++++++-------
 1 file changed, 55 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 76fb8451ab94..e0a597a2436a 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -6,9 +6,11 @@
   makeBinaryWrapper,
   stdenv,
   addDriverRunpath,
+  runCommand,
 
   cmake,
   gitMinimal,
+  python3,
   clblast,
   libdrm,
   rocmPackages,
@@ -20,9 +22,11 @@
   vulkan-tools,
   vulkan-headers,
   vulkan-loader,
+  spirv-tools,
   spirv-headers,
   shaderc,
   ccache,
+  glslang,
 
   versionCheckHook,
   writableTmpDirAsHomeHook,
@@ -120,6 +124,15 @@ let
     hash = "sha256-Lt0bIYPCXhpVRQcklbKRCo7PI39TA6Xj9puKFk4hkhw=";
   };
 
+  shadercDeps = runCommand "llama-cpp-shaderc-deps" { } ''
+    mkdir -p $out/third_party
+    cp -r ${shaderc.src}/* $out/
+    chmod -R +w $out
+    ln -s ${glslang.src} $out/third_party/glslang
+    ln -s ${spirv-tools.src} $out/third_party/spirv-tools
+    ln -s ${spirv-headers.src} $out/third_party/spirv-headers
+  '';
+
   wrapperOptions = [
     # ollama embeds llama-cpp binaries which actually run the ai models
     # these llama-cpp binaries are unaffected by the ollama binary's DT_RUNPATH
@@ -194,6 +207,7 @@ goBuild (finalAttrs: {
     autoAddDriverRunpath
   ]
   ++ lib.optionals enableVulkan [
+    python3
     ccache
     # ggml-vulkan/CMakeLists.txt does `find_package(SPIRV-Headers REQUIRED)`
     # at configure time (it builds shader code into the vulkan backend).
@@ -274,11 +288,43 @@ goBuild (finalAttrs: {
         else
           "";
 
-      cmakeFlagsCudaArchitectures = lib.optionalString enableCuda "-DCMAKE_CUDA_ARCHITECTURES='${cudaArchitectures}'";
-      cmakeFlagsRocmTargets = lib.optionalString enableRocm "-DAMDGPU_TARGETS='${rocmTargets}'";
-      cmakeFlagsBackend = lib.optionalString (
-        llamaBackend != ""
-      ) "-DOLLAMA_LLAMA_BACKENDS=${llamaBackend}";
+      cmakeFlagsCombined = builtins.concatStringsSep " " (
+        builtins.concatLists [
+          [
+            (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
+            (lib.cmakeBool "CMAKE_BUILD_WITH_INSTALL_RPATH" true)
+            (lib.cmakeBool "GGML_NATIVE" false)
+            (lib.cmakeBool "LLAMA_BUILD_EXAMPLES" false)
+            (lib.cmakeBool "LLAMA_BUILD_SERVER" true)
+            (lib.cmakeBool "LLAMA_BUILD_TESTS" (finalAttrs.finalPackage.doCheck or false))
+            (lib.cmakeBool "LLAMA_BUILD_IS_DEV" false)
+            (lib.cmakeBool "LLAMA_OPENSSL" true)
+            (lib.cmakeBool "LLAMA_TESTS_INSTALL" false)
+            (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LLAMA_CPP" "$TMPDIR/llama-cpp-src")
+            (lib.cmakeFeature "LLAMA_BUILD_NUMBER" (
+              lib.strings.removePrefix "b" finalAttrs.passthru.llamaCppVersion
+            ))
+            (lib.cmakeFeature "OLLAMA_MLX_BACKENDS" "")
+            (lib.cmakeFeature "OLLAMA_VERSION" finalAttrs.version)
+          ]
+          (lib.optionals enableCuda [
+            (lib.cmakeBool "GGML_CUDA" true)
+            (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" "'${cudaArchitectures}'")
+          ])
+          (lib.optionals enableRocm [
+            (lib.cmakeBool "GGML_HIP" true)
+            (lib.cmakeFeature "CMAKE_HIP_ARCHITECTURES" "'${rocmTargets}'")
+            (lib.cmakeFeature "CMAKE_HIP_COMPILER" "${rocmPackages.clr.hipClangPath}/clang++")
+          ])
+          (lib.optionals enableVulkan [
+            (lib.cmakeBool "GGML_VULKAN" true)
+            (lib.cmakeFeature "GGML_VULKAN_SHADERC_SOURCE_DIR" finalAttrs.passthru.shadercDeps.outPath)
+          ])
+          (lib.optionals (llamaBackend != "") [
+            (lib.cmakeFeature "OLLAMA_LLAMA_BACKENDS" llamaBackend)
+          ])
+        ]
+      );
 
     in
     ''
@@ -304,16 +350,7 @@ goBuild (finalAttrs: {
         export CMAKE_PREFIX_PATH="${spirv-headers}''${CMAKE_PREFIX_PATH:+:$CMAKE_PREFIX_PATH}"
         export NIX_CFLAGS_COMPILE="-isystem ${spirv-headers}/include $NIX_CFLAGS_COMPILE"
       ''}
-      cmake -B build \
-        -DCMAKE_SKIP_BUILD_RPATH=ON \
-        -DCMAKE_BUILD_WITH_INSTALL_RPATH=ON \
-        -DFETCHCONTENT_SOURCE_DIR_LLAMA_CPP="$TMPDIR/llama-cpp-src" \
-        -DOLLAMA_MLX_BACKENDS="" \
-        "''${cmakeFlags[@]}" \
-        ${cmakeFlagsCudaArchitectures} \
-        ${cmakeFlagsRocmTargets} \
-        ${cmakeFlagsBackend}
-
+      cmake -B build "''${cmakeFlags[@]}" ${cmakeFlagsCombined}
       cmake --build build -j $NIX_BUILD_CORES
     '';
 
@@ -387,6 +424,9 @@ goBuild (finalAttrs: {
       service-vulkan = nixosTests.ollama-vulkan;
     };
   }
+  // lib.optionalAttrs vulkanRequested {
+    inherit shadercDeps;
+  }
   // lib.optionalAttrs (!rocmRequested && !cudaRequested && !vulkanRequested) {
     updateScript = ./update.sh;
   };
