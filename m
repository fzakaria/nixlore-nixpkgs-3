From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pyg-lib: init at 0.4.0-unstable-2024-04-29
Date: Thu, 31 Aug 2023 13:39:40 +0000
Message-ID: <252573.patch.d577d55e7ed2@nixpkgs.nixlore.dev>
In-Reply-To: <252573@nixpkgs.nixlore.dev>
References: <252573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252573/commits/d577d55e7ed2f5ecd602ced962ae63d6dbf1d108
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20230831133940.NK4JWF1bybHxS654qj8tht45yRrEd1QbKN4C6budU5Q@z>

---
 .../python-modules/pyg-lib/default.nix        | 89 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyg-lib/default.nix

diff --git a/pkgs/development/python-modules/pyg-lib/default.nix b/pkgs/development/python-modules/pyg-lib/default.nix
new file mode 100644
index 000000000000..4affe028be75
--- /dev/null
+++ b/pkgs/development/python-modules/pyg-lib/default.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  torch,
+  triton,
+}:
+
+let
+  inherit (torch) cudaCapabilities cudaPackages cudaSupport;
+  cudaArchitectures = (builtins.map cudaPackages.cudaFlags.dropDot cudaCapabilities);
+  cudaArchitecturesString = lib.strings.concatStringsSep ";" cudaArchitectures;
+in
+buildPythonPackage rec {
+  pname = "pyg-lib";
+  # unstable version is required to support pytorch 2.3
+  version = "0.4.0-unstable-2024-04-29";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "pyg-team";
+    repo = "pyg-lib";
+    rev = "462a835d9593a175f552c093ddc2a19ffdc4e6a8";
+    fetchSubmodules = true;
+    hash = "sha256-8TUWlBL9L3zVsz3gk11xl9H0FvEvQDh5DtnJ4fW/XOk=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "cmake_args = [" "cmake_args = [ '-DCMAKE_CUDA_ARCHITECTURES=${cudaArchitecturesString}',"
+  '';
+
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = lib.optionals cudaSupport (with cudaPackages; [ cuda_nvcc ]);
+
+  build-system = [
+    cmake
+    ninja
+    setuptools
+  ];
+
+  env.FORCE_CUDA = if cudaSupport then 1 else 0;
+
+  buildInputs = lib.optionals cudaSupport (
+    with cudaPackages;
+    [
+      cuda_cccl
+      cuda_cudart
+      cuda_nvrtc
+      cuda_nvtx
+      libcublas
+      libcusolver
+      libcusparse
+    ]
+  );
+
+  dependencies = [
+    # implicit dependency
+    torch
+  ];
+
+  optional-dependencies = {
+    triton = [ triton ];
+  };
+
+  pythonImportsCheck = [ "pyg_lib" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preCheck = ''
+    rm -r pyg_lib
+  '';
+
+  meta = {
+    description = "Low-Level Graph Neural Network Operators for PyG";
+    homepage = "https://github.com/pyg-team/pyg-lib";
+    changelog = "https://github.com/pyg-team/pyg-lib/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 82f2c27ee8d2..06117505fdc0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9989,6 +9989,8 @@ self: super: with self; {
 
   pyfreedompro = callPackage ../development/python-modules/pyfreedompro { };
 
+  pyg-lib = callPackage ../development/python-modules/pyg-lib { };
+
   pygments-style-github = callPackage ../development/python-modules/pygments-style-github { };
 
   pygnmi = callPackage ../development/python-modules/pygnmi { };
