From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python310Packages.torch-scatter: init at 2.1.1
Date: Sat, 02 Sep 2023 03:42:02 +0000
Message-ID: <252880.patch.39175b5d6f35@nixpkgs.nixlore.dev>
In-Reply-To: <252880@nixpkgs.nixlore.dev>
References: <252880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252880/commits/39175b5d6f35e7c7a913df998d1d5dd9c1bed23a
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20230902034202.oLN93vr7-C8kzt0QO6z9eHYQdBbI83aJE-Q7KvXqSpU@z>

---
 .../python-modules/torch-scatter/default.nix  | 85 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch-scatter/default.nix

diff --git a/pkgs/development/python-modules/torch-scatter/default.nix b/pkgs/development/python-modules/torch-scatter/default.nix
new file mode 100644
index 000000000000..fa49fa223069
--- /dev/null
+++ b/pkgs/development/python-modules/torch-scatter/default.nix
@@ -0,0 +1,85 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, pythonOlder
+, which
+, pybind11
+, torch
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
+  pname = "torch-scatter";
+  version = "2.1.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "rusty1s";
+    repo = "pytorch_scatter";
+    rev = "refs/tags/${version}";
+    hash = "sha256-oAxWTX412dWFb2DYo9UbN+N1BUvg4nB/JL1cMoJIkjw=";
+  };
+
+  nativeBuildInputs = [
+    which
+  ] ++ lib.optionals cudaSupport [
+    cuda-redist
+  ];
+
+  buildInputs = [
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
+    torch
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    rm -r torch_scatter
+  '';
+
+  pythonImportsCheck = [ "torch_scatter" ];
+
+  meta = with lib; {
+    description = "PyTorch Extension Library of Optimized Scatter Operations";
+    homepage = "https://github.com/rusty1s/pytorch_scatter";
+    changelog = "https://github.com/rusty1s/pytorch_scatter/releases/tag/${src.rev}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 83fb9071a2eb..ced846db9658 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12924,6 +12924,8 @@ self: super: with self; {
 
   torch-cluster = callPackage ../development/python-modules/torch-cluster { };
 
+  torch-scatter = callPackage ../development/python-modules/torch-scatter { };
+
   torch-tb-profiler = callPackage ../development/python-modules/torch-tb-profiler/default.nix { };
 
   torchaudio = callPackage ../development/python-modules/torchaudio { };
