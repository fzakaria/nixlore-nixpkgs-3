From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lfortran: 0.69.0 -> 0.71.0
Date: Sun, 13 Dec 2026 15:19:16 +0000
Message-ID: <601893.patch.28120a67f1a4@nixpkgs.nixlore.dev>
In-Reply-To: <601893@nixpkgs.nixlore.dev>
References: <601893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601893/commits/28120a67f1a4304e7be24cd04ab6927961fca105
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213151916.QtUiXwp8xq9LFWIJK2VeEItleZGpzRwqAOAB6wwueRk@z>

upstream update required manual intervention, namely:

- add lld, which the driver now links statically on Linux.
- link the Polly static archives with the other LLVM archives;
  libLLVMLTO.a references getPollyPluginInfo() in nixpkgs' Polly-enabled
  lLVM.
- disable test_lld_toolchain_discovery: the built-in LLD expects GCC and
  glibc in one FHS/Conda-style prefix, not in separate store paths.
- default LFORTRAN_LINKER to clang, since the built-in LLD cannot discover
  a Nix toolchain.

Assisted-by: OpenCode (DeepSeek V4.1 Flash)
---
 pkgs/by-name/lf/lfortran/package.nix | 42 +++++++++++++++++++++-------
 1 file changed, 32 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/lf/lfortran/package.nix b/pkgs/by-name/lf/lfortran/package.nix
index 123b3f6a0ed5..33616a4153a8 100644
--- a/pkgs/by-name/lf/lfortran/package.nix
+++ b/pkgs/by-name/lf/lfortran/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lfortran";
-  version = "0.69.0";
+  version = "0.71.0";
 
   src = fetchFromGitHub {
     owner = "lfortran";
     repo = "lfortran";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wx/8u8kKQkXgR29wXTS6xtOR+w7c30ELrqGysx6koOc=";
+    hash = "sha256-/2PN9P7AEzJa9Wn3FbswXwirFX5cTKF7jO6ufOZgeqI=";
   };
 
   strictDeps = true;
@@ -53,16 +53,25 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontUseNinjaCheck = true;
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Sandboxed builds lack access to Metal GPU devices
-    "test_gpu_launch_geometry_metal"
-    "test_gpu_metal_runtime"
-    "test_gpu_metal_memory"
-    # Sandboxed builds lack pseudo-terminal (PTY) access
-    "test_repl"
-  ];
+  disabledTests =
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      # Sandboxed builds lack access to Metal GPU devices
+      "test_gpu_launch_geometry_metal"
+      "test_gpu_metal_runtime"
+      "test_gpu_metal_memory"
+      # Sandboxed builds lack pseudo-terminal (PTY) access
+      "test_repl"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      # The built-in LLD looks for GCC's startup objects in a single
+      # Conda/FHS-style prefix. Nix splits GCC, glibc and their crt*.o files
+      # across separate store paths, so the built-in linker cannot discover a
+      # toolchain here. The binary defaults to the external clang driver.
+      "test_lld_toolchain_discovery"
+    ];
 
   buildInputs = [
+    llvmPackages.lld
     llvmPackages.llvm
     zstd
     zlib
@@ -96,6 +105,15 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs build0.sh
     substituteInPlace build0.sh \
       --replace-fail "source ci/version.sh" "echo \"${finalAttrs.version}\" > version"
+
+    # LFortran links LLD and LLVM statically, globbing libLLVM*.a. Our LLVM is
+    # built with Polly, so libLLVMLTO.a references getPollyPluginInfo(), which
+    # only libPolly.a provides (llvm-config --link-static --libs lto lists
+    # -lPolly -lPollyISL). Include the Polly archives in that glob.
+    substituteInPlace src/bin/CMakeLists.txt \
+      --replace-fail \
+        'file(GLOB _llvm_static_libs "''${LLVM_LIBRARY_DIR}/libLLVM*.a")' \
+        'file(GLOB _llvm_static_libs "''${LLVM_LIBRARY_DIR}/libLLVM*.a" "''${LLVM_LIBRARY_DIR}/libPolly*.a")'
   '';
 
   preCheck = ''
@@ -105,8 +123,12 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   # clang links executables; `-g` runs llvm-dwarfdump (and dsymutil on Darwin).
+  # Default to the external driver: LFortran's built-in LLD cannot discover a
+  # Nix toolchain (see disabledTests above). Users can still pass
+  # `--linker=lld` explicitly.
   postInstall = ''
     wrapProgram $out/bin/lfortran \
+      --set-default LFORTRAN_LINKER clang \
       --prefix PATH : ${
         lib.makeBinPath [
           llvmPackages.clang
