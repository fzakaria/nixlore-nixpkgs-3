From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python310Packages.torch-sparse: init at 0.6.17
Date: Sat, 02 Sep 2023 03:42:04 +0000
Message-ID: <252880.patch.3df7aac31249@nixpkgs.nixlore.dev>
In-Reply-To: <252880@nixpkgs.nixlore.dev>
References: <252880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252880/commits/3df7aac312494fc5c46a74c60d980e4071cc05b1
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20230902034204.QArEl__8KuQI8KS6_8xSlDMSOTrE7efWs3oBhM0w1eQ@z>

---
 .../python-modules/torch-sparse/default.nix   | 91 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch-sparse/default.nix

diff --git a/pkgs/development/python-modules/torch-sparse/default.nix b/pkgs/development/python-modules/torch-sparse/default.nix
new file mode 100644
index 000000000000..bc9d96289eba
--- /dev/null
+++ b/pkgs/development/python-modules/torch-sparse/default.nix
@@ -0,0 +1,91 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, pythonOlder
+, parallel-hashmap
+, which
+, pybind11
+, scipy
+, torch
+, torch-scatter
+, symlinkJoin
+}:
+let
+  inherit (torch) cudaCapabilities cudaPackages cudaSupport;
+  inherit (cudaPackages) backendStdenv cudaVersion;
+
+  cuda-redist = symlinkJoin {
+    name = "cuda-redist-${cudaVersion}";
+    paths = with cudaPackages; [
+      cuda_cccl
+      cuda_cudart
+      cuda_nvcc
+      libcublas
+      libcusolver
+      libcusparse
+    ];
+  };
+in
+
+buildPythonPackage rec {
+  pname = "torch-sparse";
+  version = "0.6.17";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "rusty1s";
+    repo = "pytorch_sparse";
+    rev = "refs/tags/${version}";
+    hash = "sha256-SCBSWt2uDfHL/Bnv0xrZ0T2DagTGIU2+jwxPMtDAAWU=";
+  };
+
+  nativeBuildInputs = [
+    which
+  ] ++ lib.optionals cudaSupport [
+    cuda-redist
+  ];
+
+  buildInputs = [
+    parallel-hashmap
+    pybind11
+  ];
+
+  preBuild = lib.optionalString cudaSupport ''
+    export CC=${backendStdenv.cc}/bin/cc
+    export CXX=${backendStdenv.cc}/bin/c++
+  '';
+
+  env = lib.optionalAttrs cudaSupport {
+    FORCE_CUDA = lib.optionalString cudaSupport "1";
+    TORCH_CUDA_ARCH_LIST = lib.concatStringsSep ";" cudaCapabilities;
+  };
+
+  enableParallelBuilding = true;
+
+  propagatedBuildInputs = [
+    scipy
+    torch
+    torch-scatter
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    rm -r torch_sparse
+  '';
+
+  pythonImportsCheck = [ "torch_sparse" ];
+
+  meta = with lib; {
+    description = "PyTorch Extension Library of Optimized Autograd Sparse Matrix Operations";
+    homepage = "https://github.com/rusty1s/pytorch_sparse";
+    changelog = "https://github.com/rusty1s/pytorch_sparse/releases/tag/${src.rev}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6b1a56168de..d5af8eb518bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12926,6 +12926,8 @@ self: super: with self; {
 
   torch-scatter = callPackage ../development/python-modules/torch-scatter { };
 
+  torch-sparse = callPackage ../development/python-modules/torch-sparse { };
+
   torch-spline-conv = callPackage ../development/python-modules/torch-spline-conv { };
 
   torch-tb-profiler = callPackage ../development/python-modules/torch-tb-profiler/default.nix { };
