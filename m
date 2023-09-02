From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python310Packages.torch-spline-conv: init at 1.2.2
Date: Sat, 02 Sep 2023 03:42:03 +0000
Message-ID: <252880.patch.f7282ebf8340@nixpkgs.nixlore.dev>
In-Reply-To: <252880@nixpkgs.nixlore.dev>
References: <252880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252880/commits/f7282ebf8340e920207adbdd9ad2512bfa57923d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20230902034203.7qa7nP_v7Lk1r_UY06cCyd2qZYWFc0sZWOV9GqwwHKA@z>

---
 .../torch-spline-conv/default.nix             | 85 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch-spline-conv/default.nix

diff --git a/pkgs/development/python-modules/torch-spline-conv/default.nix b/pkgs/development/python-modules/torch-spline-conv/default.nix
new file mode 100644
index 000000000000..add24818ef05
--- /dev/null
+++ b/pkgs/development/python-modules/torch-spline-conv/default.nix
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
+  pname = "torch-spline-conv";
+  version = "1.2.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "rusty1s";
+    repo = "pytorch_spline_conv";
+    rev = "refs/tags/${version}";
+    hash = "sha256-B7I0vs7SoJ99N9xYRAOsvdbb0DGw6xn1d27fshmqTQI=";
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
+    rm -r torch_spline_conv
+  '';
+
+  pythonImportsCheck = [ "torch_spline_conv" ];
+
+  meta = with lib; {
+    description = "Implementation of the Spline-Based Convolution Operator of SplineCNN in PyTorch";
+    homepage = "https://github.com/rusty1s/pytorch_spline_conv";
+    changelog = "https://github.com/rusty1s/pytorch_spline_conv/releases/tag/${src.rev}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ced846db9658..b6b1a56168de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12926,6 +12926,8 @@ self: super: with self; {
 
   torch-scatter = callPackage ../development/python-modules/torch-scatter { };
 
+  torch-spline-conv = callPackage ../development/python-modules/torch-spline-conv { };
+
   torch-tb-profiler = callPackage ../development/python-modules/torch-tb-profiler/default.nix { };
 
   torchaudio = callPackage ../development/python-modules/torchaudio { };
