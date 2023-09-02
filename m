From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python310Packages.torch-cluster: init at 1.6.1
Date: Sat, 02 Sep 2023 03:42:01 +0000
Message-ID: <252880.patch.4b426cc60ad1@nixpkgs.nixlore.dev>
In-Reply-To: <252880@nixpkgs.nixlore.dev>
References: <252880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252880/commits/4b426cc60ad1342fa2ef8fb8b3ebc84e94bf77bb
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20230902034201.iaBmIGEFA942UV9dybPlUq01jIBzURXyFnVun4fAhhw@z>

---
 .../python-modules/torch-cluster/default.nix  | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch-cluster/default.nix

diff --git a/pkgs/development/python-modules/torch-cluster/default.nix b/pkgs/development/python-modules/torch-cluster/default.nix
new file mode 100644
index 000000000000..4571909b8caa
--- /dev/null
+++ b/pkgs/development/python-modules/torch-cluster/default.nix
@@ -0,0 +1,88 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, pythonOlder
+, which
+, pybind11
+, scipy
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
+      libcurand
+      libcusolver
+      libcusparse
+    ];
+  };
+in
+
+buildPythonPackage rec {
+  pname = "torch-cluster";
+  version = "1.6.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "rusty1s";
+    repo = "pytorch_cluster";
+    rev = "refs/tags/${version}";
+    hash = "sha256-ok3rFjp+Q/oqIRBSIHJy6yvhELkOSzwgtAcJTZO6ZS8=";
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
+    scipy
+    torch
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    rm -r torch_cluster
+  '';
+
+  pythonImportsCheck = [ "torch_cluster" ];
+
+  meta = with lib; {
+    description = "PyTorch Extension Library of Optimized Graph Cluster Algorithms";
+    homepage = "https://github.com/rusty1s/pytorch_cluster";
+    changelog = "https://github.com/rusty1s/pytorch_cluster/releases/tag/${src.rev}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed1951b06d49..83fb9071a2eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12922,6 +12922,8 @@ self: super: with self; {
     rocmSupport = false;
   };
 
+  torch-cluster = callPackage ../development/python-modules/torch-cluster { };
+
   torch-tb-profiler = callPackage ../development/python-modules/torch-tb-profiler/default.nix { };
 
   torchaudio = callPackage ../development/python-modules/torchaudio { };
