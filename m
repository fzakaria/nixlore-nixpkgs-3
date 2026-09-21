From: "Alessio Caiazza" <code.git@caiazza.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ds4: add metal backend
Date: Mon, 21 Sep 2026 00:10:40 +0000
Message-ID: <565378.patch.331bc513b24e@nixpkgs.nixlore.dev>
In-Reply-To: <565378@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378/commits/331bc513b24e7481e761ce287d9e77aaf3b20068
X-GitHub-Login: asosnovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's default Darwin target builds the Metal engine, which is
what Apple Silicon users want, so make it the default there.

Metal kernels are compiled from source at startup and looked up
relative to the working directory, so install them under share/ds4
and patch ds4_metal.m to look there. The installed set is derived from
ds4_metal.m itself, so a renamed or added kernel fails the build
instead of the first run.

Build against the macOS 26 SDK: the Metal 4 paths are compiled only
when the SDK allows them and are gated at runtime. ds4_metal.m calls
the macOS 15 useResidencySet: unguarded, hence the 15.0 minimum.

The CPU checks and `ds4 --help` do not open a Metal device, so they
run for this backend too.

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/ds/ds4/package.nix | 72 +++++++++++++++++++++++++++------
 1 file changed, 59 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ds/ds4/package.nix b/pkgs/by-name/ds/ds4/package.nix
index 2c6642822bea..ec0552921550 100644
--- a/pkgs/by-name/ds/ds4/package.nix
+++ b/pkgs/by-name/ds/ds4/package.nix
@@ -7,8 +7,10 @@
   python3,
   rocmPackages,
   cudaPackages,
+  apple-sdk_26,
+  darwinMinVersionHook,
   unstableGitUpdater,
-  backend ? "cpu",
+  backend ? if stdenv.hostPlatform.isDarwin then "metal" else "cpu",
 
   # CPU microarchitecture for `-march=` (e.g. "x86-64-v3", "native").
   # Defaults to empty (baseline ISA, reproducible) unless overridden; upstream default of `-march=native` is host-specific.
@@ -23,6 +25,7 @@
 
 assert lib.elem backend [
   "cpu"
+  "metal"
   "rocm"
   "cuda"
 ];
@@ -70,6 +73,7 @@ let
   buildTarget =
     {
       cpu = "cpu";
+      metal = "all";
       rocm = "strix-halo";
       cuda = "cuda";
     }
@@ -78,6 +82,7 @@ let
   backendMakeFlags =
     {
       cpu = [ ];
+      metal = [ ];
       rocm = [
         "ROCM_ARCH=${resolvedRocmArch}"
         # Keep the upstream Makefile flags and add the ROCm store paths. hipcc
@@ -96,7 +101,14 @@ let
     .${backend};
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "ds4" + lib.optionalString (backend != "cpu") "-${backend}";
+  pname =
+    "ds4"
+    + lib.optionalString (
+      !lib.elem backend [
+        "cpu"
+        "metal"
+      ]
+    ) "-${backend}";
   version = "0-unstable-2026-11-03";
 
   src = fetchFromGitHub {
@@ -122,20 +134,37 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals (backend == "cuda") [
       cudaPackages.cuda_cudart
       cudaPackages.libcublas
+    ]
+    # The Metal 4 paths are compiled only against a macOS 26 SDK and gated at runtime.
+    # useResidencySet: (macOS 15) is called unguarded.
+    ++ lib.optionals (backend == "metal") [
+      apple-sdk_26
+      (darwinMinVersionHook "15.0")
     ];
 
-  postPatch = lib.optionalString (backend == "cuda") ''
-    # The linker wrapper finds cudart and cublas through buildInputs.
-    # nvcc needs -Xcompiler for NATIVE_CPU_FLAG only when a CPU target is set.
-    substituteInPlace Makefile \
-      --replace-fail ' -L$(CUDA_HOME)/targets/sbsa-linux/lib -L$(CUDA_HOME)/lib64' "" \
-      --replace-fail '-Xcompiler $(NATIVE_CPU_FLAG) ' '$(if $(strip $(NATIVE_CPU_FLAG)),-Xcompiler $(NATIVE_CPU_FLAG) )'
-  '';
+  postPatch =
+    lib.optionalString (backend == "cuda") ''
+      # The linker wrapper finds cudart and cublas through buildInputs.
+      # nvcc needs -Xcompiler for NATIVE_CPU_FLAG only when a CPU target is set.
+      substituteInPlace Makefile \
+        --replace-fail ' -L$(CUDA_HOME)/targets/sbsa-linux/lib -L$(CUDA_HOME)/lib64' "" \
+        --replace-fail '-Xcompiler $(NATIVE_CPU_FLAG) ' '$(if $(strip $(NATIVE_CPU_FLAG)),-Xcompiler $(NATIVE_CPU_FLAG) )'
+    ''
+    + lib.optionalString (backend == "metal") ''
+      # Metal kernels are compiled from source at startup and looked up relative
+      # to the working directory. Look in $out/share/ds4 first.
+      substituteInPlace ds4_metal.m \
+        --replace-fail '[paths addObject:spec[1]];' \
+          '[paths addObject:[@"'"$out"'/share/ds4/" stringByAppendingString:spec[1]]];'
+    '';
 
   makeFlags = [ "NATIVE_CPU_FLAG=${marchFlag}" ] ++ backendMakeFlags;
   buildFlags = [ buildTarget ];
 
-  doCheck = backend == "cpu";
+  doCheck = lib.elem backend [
+    "cpu"
+    "metal"
+  ];
   # Upstream's full test target links GPU tests with nvcc on Linux.
   checkTarget = "tests/test_layer_pack tests/test_gpu_args q4k-dot-test mxfp4-dot-test";
   postCheck = ''
@@ -156,6 +185,13 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)' 'ROOT=''${DS4_HOME:-$PWD}' \
       --replace-fail '$ROOT/gguf-tools/merge_deepseek41_shards.py' "$out/libexec/ds4/merge_deepseek41_shards.py" \
       --replace-warn './download_model.sh' 'ds4-download-model'
+  ''
+  + lib.optionalString (backend == "metal") ''
+    # ds4 aborts at startup if any kernel source it names is missing.
+    grep -oE '@"metal/[^"]+\.metal"' ds4_metal.m | tr -d '@"' | sort -u \
+      | xargs install -Dm644 -t "$out/share/ds4/metal"
+  ''
+  + ''
     runHook postInstall
   '';
 
@@ -169,8 +205,11 @@ stdenv.mkDerivation (finalAttrs: {
       }
   '';
 
-  # Only the CPU variant can run without a GPU
-  doInstallCheck = backend == "cpu";
+  # Metal is fine too: `--help` exits before the device is opened.
+  doInstallCheck = lib.elem backend [
+    "cpu"
+    "metal"
+  ];
   installCheckPhase = ''
     runHook preInstallCheck
     "$out/bin/ds4" --help >/dev/null
@@ -188,7 +227,14 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/antirez/ds4";
     license = lib.licenses.mit;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
-    platforms = lib.platforms.linux;
+    platforms =
+      {
+        cpu = lib.platforms.linux ++ lib.platforms.darwin;
+        metal = lib.platforms.darwin;
+        rocm = lib.platforms.linux;
+        cuda = lib.platforms.linux;
+      }
+      .${backend};
     mainProgram = "ds4";
     maintainers = with lib.maintainers; [ asosnovsky ];
   };
