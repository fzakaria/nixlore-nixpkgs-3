From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] torch-mlir: expose Python bindings through python3Packages
Date: Mon, 28 Dec 2026 20:47:46 +0000
Message-ID: <608658.patch.1fdd806710a0@nixpkgs.nixlore.dev>
In-Reply-To: <608658@nixpkgs.nixlore.dev>
References: <608658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608658/commits/1fdd806710a021958c3687b224223b2bbf639d11
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/to/torch-mlir/package.nix        | 91 +----------------
 .../by-name/to/torch-mlir/torch-mlir-llvm.nix | 50 ----------
 .../python-modules/torch-mlir/default.nix     | 99 +++++++++++++++++++
 .../torch-mlir/torch-mlir-llvm.nix            | 51 ++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 5 files changed, 154 insertions(+), 139 deletions(-)
 delete mode 100644 pkgs/by-name/to/torch-mlir/torch-mlir-llvm.nix
 create mode 100644 pkgs/development/python-modules/torch-mlir/default.nix
 create mode 100644 pkgs/development/python-modules/torch-mlir/torch-mlir-llvm.nix

diff --git a/pkgs/by-name/to/torch-mlir/package.nix b/pkgs/by-name/to/torch-mlir/package.nix
index aabfe99c7f4c..18cb3cb68bca 100644
--- a/pkgs/by-name/to/torch-mlir/package.nix
+++ b/pkgs/by-name/to/torch-mlir/package.nix
@@ -1,90 +1,3 @@
-{
-  lib,
-  clangStdenv,
-  callPackage,
-  fetchFromGitHub,
-  cmake,
-  lit,
-  ninja,
-  python3,
-  nix-update-script,
-}:
+{ python3Packages }:
 
-let
-  torch-mlir-llvm = callPackage ./torch-mlir-llvm.nix { };
-in
-python3.pkgs.toPythonModule (
-  # StableHLO's Python bindings use Clang-specific warning flags.
-  clangStdenv.mkDerivation {
-    pname = "torch-mlir";
-    version = "0-unstable-2026-12-28";
-
-    src = fetchFromGitHub {
-      owner = "llvm";
-      repo = "torch-mlir";
-      rev = "7d5b120fba4ff73390d7dead9654f1eb007c8740";
-      fetchSubmodules = true;
-      hash = "sha256-RU+Gs35c+YhR7V+22pW1W0Y1dPF0y8ksx26L1ncLbvE=";
-    };
-
-    requiredSystemFeatures = [ "big-parallel" ];
-
-    __structuredAttrs = true;
-    strictDeps = true;
-
-    nativeBuildInputs = [
-      cmake
-      ninja
-      python3
-      python3.pkgs.nanobind
-    ];
-
-    buildInputs = [ torch-mlir-llvm ];
-
-    propagatedBuildInputs = with python3.pkgs; [
-      ml-dtypes
-      numpy
-      packaging
-    ];
-
-    cmakeFlags = [
-      (lib.cmakeFeature "MLIR_DIR" "${torch-mlir-llvm.dev}/lib/cmake/mlir")
-      (lib.cmakeFeature "LLVM_DIR" "${torch-mlir-llvm.dev}/lib/cmake/llvm")
-      (lib.cmakeFeature "LLVM_TOOLS_INSTALL_DIR" "bin")
-      (lib.cmakeFeature "LLVM_EXTERNAL_LIT" "${lit}/bin/.lit-wrapped")
-      (lib.cmakeBool "TORCH_MLIR_INCLUDE_TESTS" false)
-    ];
-
-    postInstall = ''
-      mkdir -p "$out/${python3.sitePackages}"
-      mv "$out/python_packages/torch_mlir/torch_mlir" "$out/${python3.sitePackages}/"
-      ln -s "$out/bin/torch-mlir-opt" "$out/${python3.sitePackages}/torch_mlir/_mlir_libs/"
-    '';
-
-    doInstallCheck = true;
-    postInstallCheck = ''
-      "$out/bin/torch-mlir-opt" --show-dialects | grep -w torch
-    '';
-
-    passthru = {
-      llvm = torch-mlir-llvm;
-      updateScript = nix-update-script {
-        extraArgs = [ "--version=branch" ];
-      };
-    };
-
-    meta = {
-      description = "Support from the PyTorch ecosystem to the MLIR ecosystem";
-      homepage = "https://github.com/llvm/torch-mlir";
-      license =
-        with lib.licenses;
-        OR [
-          (WITH asl20 llvm-exception)
-          bsd3
-        ];
-      mainProgram = "torch-mlir-opt";
-      maintainers = with lib.maintainers; [ rcoeurjoly ];
-      platforms = python3.meta.platforms;
-    };
-  }
-)
+python3Packages.toPythonApplication python3Packages.torch-mlir
diff --git a/pkgs/by-name/to/torch-mlir/torch-mlir-llvm.nix b/pkgs/by-name/to/torch-mlir/torch-mlir-llvm.nix
deleted file mode 100644
index 16ab7c14e616..000000000000
--- a/pkgs/by-name/to/torch-mlir/torch-mlir-llvm.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  ninja,
-  torch-mlir,
-  llvm,
-  python3,
-}:
-
-stdenv.mkDerivation {
-  pname = torch-mlir.pname + "-llvm";
-  inherit (torch-mlir) version src;
-
-  requiredSystemFeatures = [ "big-parallel" ];
-
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    python3
-    python3.pkgs.nanobind
-  ];
-
-  cmakeDir = "../externals/llvm-project/llvm";
-
-  cmakeFlags = [
-    (lib.cmakeFeature "LLVM_ENABLE_PROJECTS" "mlir")
-    (lib.cmakeFeature "LLVM_TARGETS_TO_BUILD" "host")
-    (lib.cmakeBool "LLVM_ENABLE_ASSERTIONS" true)
-    (lib.cmakeBool "LLVM_BUILD_TOOLS" false)
-    (lib.cmakeBool "LLVM_INSTALL_UTILS" true)
-    (lib.cmakeBool "LLVM_INCLUDE_TESTS" false)
-    (lib.cmakeBool "LLVM_INCLUDE_BENCHMARKS" false)
-    (lib.cmakeBool "MLIR_ENABLE_BINDINGS_PYTHON" true)
-    (lib.cmakeBool "MLIR_INSTALL_AGGREGATE_OBJECTS" true)
-    (lib.cmakeBool "MLIR_PYTHON_STUBGEN_ENABLED" false)
-    (lib.cmakeFeature "CMAKE_INSTALL_PACKAGEDIR" "${placeholder "dev"}/lib/cmake")
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  meta = llvm.meta // {
-    inherit (torch-mlir.meta) maintainers;
-  };
-}
diff --git a/pkgs/development/python-modules/torch-mlir/default.nix b/pkgs/development/python-modules/torch-mlir/default.nix
new file mode 100644
index 000000000000..2f7ca3b1bc90
--- /dev/null
+++ b/pkgs/development/python-modules/torch-mlir/default.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  buildPythonPackage,
+  clangStdenv,
+  callPackage,
+  fetchFromGitHub,
+  cmake,
+  lit,
+  nanobind,
+  ninja,
+  python,
+  ml-dtypes,
+  numpy,
+  packaging,
+  nix-update-script,
+}:
+
+# StableHLO's Python bindings use Clang-specific warning flags.
+buildPythonPackage.override { stdenv = clangStdenv; } (
+  finalAttrs:
+  let
+    torch-mlir-llvm = callPackage ./torch-mlir-llvm.nix {
+      inherit cmake ninja;
+      torch-mlir = finalAttrs.finalPackage;
+    };
+  in
+  {
+    pname = "torch-mlir";
+    version = "0-unstable-2026-12-28";
+    pyproject = false;
+
+    src = fetchFromGitHub {
+      owner = "llvm";
+      repo = "torch-mlir";
+      rev = "7d5b120fba4ff73390d7dead9654f1eb007c8740";
+      fetchSubmodules = true;
+      hash = "sha256-RU+Gs35c+YhR7V+22pW1W0Y1dPF0y8ksx26L1ncLbvE=";
+    };
+
+    requiredSystemFeatures = [ "big-parallel" ];
+
+    nativeBuildInputs = [
+      cmake
+      ninja
+      nanobind
+    ];
+
+    buildInputs = [ torch-mlir-llvm ];
+
+    dependencies = [
+      ml-dtypes
+      numpy
+      packaging
+    ];
+
+    cmakeFlags = [
+      (lib.cmakeFeature "MLIR_DIR" "${torch-mlir-llvm.dev}/lib/cmake/mlir")
+      (lib.cmakeFeature "LLVM_DIR" "${torch-mlir-llvm.dev}/lib/cmake/llvm")
+      (lib.cmakeFeature "LLVM_TOOLS_INSTALL_DIR" "bin")
+      (lib.cmakeFeature "LLVM_EXTERNAL_LIT" "${lit}/bin/.lit-wrapped")
+      (lib.cmakeBool "TORCH_MLIR_INCLUDE_TESTS" false)
+    ];
+
+    postInstall = ''
+      mkdir -p "$out/${python.sitePackages}"
+      mv "$out/python_packages/torch_mlir/torch_mlir" "$out/${python.sitePackages}/"
+      ln -s "$out/bin/torch-mlir-opt" "$out/${python.sitePackages}/torch_mlir/_mlir_libs/"
+    '';
+
+    pythonImportsCheck = [
+      "torch_mlir.ir"
+      "torch_mlir.dialects.torch"
+    ];
+
+    postInstallCheck = ''
+      "$out/bin/torch-mlir-opt" --show-dialects | grep -w torch
+    '';
+
+    passthru = {
+      llvm = torch-mlir-llvm;
+      updateScript = nix-update-script {
+        extraArgs = [ "--version=branch" ];
+      };
+    };
+
+    meta = {
+      description = "Support from the PyTorch ecosystem to the MLIR ecosystem";
+      homepage = "https://github.com/llvm/torch-mlir";
+      license =
+        with lib.licenses;
+        OR [
+          (WITH asl20 llvm-exception)
+          bsd3
+        ];
+      mainProgram = "torch-mlir-opt";
+      maintainers = with lib.maintainers; [ rcoeurjoly ];
+    };
+  }
+)
diff --git a/pkgs/development/python-modules/torch-mlir/torch-mlir-llvm.nix b/pkgs/development/python-modules/torch-mlir/torch-mlir-llvm.nix
new file mode 100644
index 000000000000..0d1abc1f6dba
--- /dev/null
+++ b/pkgs/development/python-modules/torch-mlir/torch-mlir-llvm.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  ninja,
+  torch-mlir,
+  llvm,
+  python,
+  nanobind,
+}:
+
+stdenv.mkDerivation {
+  pname = torch-mlir.pname + "-llvm";
+  inherit (torch-mlir) version src;
+
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    python
+    nanobind
+  ];
+
+  cmakeDir = "../externals/llvm-project/llvm";
+
+  cmakeFlags = [
+    (lib.cmakeFeature "LLVM_ENABLE_PROJECTS" "mlir")
+    (lib.cmakeFeature "LLVM_TARGETS_TO_BUILD" "host")
+    (lib.cmakeBool "LLVM_ENABLE_ASSERTIONS" true)
+    (lib.cmakeBool "LLVM_BUILD_TOOLS" false)
+    (lib.cmakeBool "LLVM_INSTALL_UTILS" true)
+    (lib.cmakeBool "LLVM_INCLUDE_TESTS" false)
+    (lib.cmakeBool "LLVM_INCLUDE_BENCHMARKS" false)
+    (lib.cmakeBool "MLIR_ENABLE_BINDINGS_PYTHON" true)
+    (lib.cmakeBool "MLIR_INSTALL_AGGREGATE_OBJECTS" true)
+    (lib.cmakeBool "MLIR_PYTHON_STUBGEN_ENABLED" false)
+    (lib.cmakeFeature "CMAKE_INSTALL_PACKAGEDIR" "${placeholder "dev"}/lib/cmake")
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  meta = llvm.meta // {
+    inherit (torch-mlir.meta) maintainers;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c34845ec436..ee46ef9fe832 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21483,6 +21483,8 @@ self: super: with self; {
 
   torch-memory-saver = callPackage ../development/python-modules/torch-memory-saver { };
 
+  torch-mlir = callPackage ../development/python-modules/torch-mlir { inherit (pkgs) cmake ninja; };
+
   # Required to test triton
   torch-no-triton = self.torch.override { tritonSupport = false; };
 
