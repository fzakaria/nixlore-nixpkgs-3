From: "Tim Nieradzik" <tim@metastack.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Keras: 1.0.3 -> 1.1.1
Date: Tue, 29 Nov 2016 18:11:24 +0000
Message-ID: <20798.patch.b565cc2afa12@nixpkgs.nixlore.dev>
In-Reply-To: <20798@nixpkgs.nixlore.dev>
References: <20798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20798/commits/b565cc2afa12b84ddc71aec6e59634dba21c94c0
X-GitHub-Login: tindzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../Theano/theano-with-cuda/default.nix       | 19 +++---------------
 .../libgpuarray/cuda/default.nix              |  6 +++---
 .../python-modules/pycuda/default.nix         |  2 +-
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            | 20 ++++++++++---------
 5 files changed, 19 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/Theano/theano-with-cuda/default.nix b/pkgs/development/python-modules/Theano/theano-with-cuda/default.nix
index c9ea79bef9a8..9060b6c79a7b 100644
--- a/pkgs/development/python-modules/Theano/theano-with-cuda/default.nix
+++ b/pkgs/development/python-modules/Theano/theano-with-cuda/default.nix
@@ -17,30 +17,17 @@
 }:
 
 buildPythonPackage rec {
-  name = "Theano-cuda-${version}";
+  name = "Theano-CUDA-${version}";
   version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "Theano";
     repo = "Theano";
-    rev = "46fbfeb628220b5e42bf8277a5955c52d153e874";
-    sha256 = "1sl91gli3jaw5gpjqqab4fiq4x6282spqciaid1s65pjsf3k55sc";
+    rev = "cdac0c69c24cf730eb6689037f9c41bdf1c43686";
+    sha256 = "1wi2sx8kr1jqj15k7w1bmb3hrjkkfgyp2iwqy5q3mqz15k5k377f";
   };
 
   doCheck = false;
-
-  patchPhase = ''
-    pushd theano/sandbox/gpuarray
-    sed -i -re '2s/^/from builtins import bytes\n/g' subtensor.py
-    sed -i -re "s/(b'2')/int(bytes(\1))/g" subtensor.py
-    sed -i -re "s/(ctx.bin_id\[\-2\])/int(\1)/g" subtensor.py
-
-    sed -i -re '2s/^/from builtins import bytes\n/g' dnn.py
-    sed -i -re "s/(b'30')/int(bytes(\1))/g" dnn.py
-    sed -i -re "s/(ctx.bin_id\[\-2:\])/int(\1)/g" dnn.py
-    popd
-  '';
-
   dontStrip = true;
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/libgpuarray/cuda/default.nix b/pkgs/development/python-modules/libgpuarray/cuda/default.nix
index a9c64cd7d7f8..7ae0f8b8cc37 100644
--- a/pkgs/development/python-modules/libgpuarray/cuda/default.nix
+++ b/pkgs/development/python-modules/libgpuarray/cuda/default.nix
@@ -26,8 +26,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Theano"; 
     repo = "libgpuarray";
-    rev = "fc36a40526c0a8303ace6c574ffdefba7feafe17"; 
-    sha256 = "1kb0k42addqjxiahlcbv6v6271yhsmz71j12186fpy60870i7zm7"; 
+    rev = "6779942f29ff56adff0ed7fbcdc5a41aeeeeda1c";
+    sha256 = "093m0g87myp8jajshp66swhjgxg485cpa857ydyyjmcbaknmry0w";
   }; 
 
   doCheck = true;
@@ -120,7 +120,7 @@ EOF
 
   meta = with stdenv.lib; {
     homepage = https://github.com/Theano/libgpuarray;
-    description = "Library to manipulate tensors on GPU.";
+    description = "Library to manipulate tensors on the GPU";
     license = licenses.free;
     maintainers = with maintainers; [ artuuge ];
     platforms = platforms.linux;
diff --git a/pkgs/development/python-modules/pycuda/default.nix b/pkgs/development/python-modules/pycuda/default.nix
index 471ffbe6c354..53ac42f99a9f 100644
--- a/pkgs/development/python-modules/pycuda/default.nix
+++ b/pkgs/development/python-modules/pycuda/default.nix
@@ -67,7 +67,7 @@ buildPythonPackage rec {
 
   meta = with stdenv.lib; {
     homepage = https://github.com/inducer/pycuda/;
-    description = "CUDA integration for Python.";
+    description = "CUDA integration for Python";
     license = licenses.mit;
     maintainers = with maintainers; [ artuuge ];
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d9a1f1eb12e..229becd244cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16495,7 +16495,7 @@ in
   blas = callPackage ../development/libraries/science/math/blas { };
 
   clblas-cuda = callPackage ../development/libraries/science/math/clblas/cuda {
-    cudatoolkit = pkgs.cudatoolkit75;
+    cudatoolkit = pkgs.cudatoolkit8;
     inherit (linuxPackages) nvidia_x11;
   };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e558c7d43aeb..cc2889ca0fd7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8646,7 +8646,7 @@ in {
   };
 
   pycuda = callPackage ../development/python-modules/pycuda rec {
-    cudatoolkit = pkgs.cudatoolkit75;
+    cudatoolkit = pkgs.cudatoolkit8;
     inherit (pkgs.stdenv) mkDerivation;
     inherit pythonOlder;
   };
@@ -13511,7 +13511,7 @@ in {
   libgpuarray-cuda = callPackage ../development/python-modules/libgpuarray/cuda/default.nix rec {
     inherit (self) numpy scipy;
     inherit (pkgs.linuxPackages) nvidia_x11;
-    cudatoolkit = pkgs.cudatoolkit75;
+    cudatoolkit = pkgs.cudatoolkit8;
     clblas = pkgs.clblas-cuda;
   };
 
@@ -23357,12 +23357,12 @@ in {
 
   TheanoWithCuda = callPackage ../development/python-modules/Theano/theano-with-cuda (
   let
-    boost = pkgs.boost159.override {
+    boost = pkgs.boost160.override {
       inherit (self) python numpy scipy;
     };
   in rec {
-    cudatoolkit = pkgs.cudatoolkit75;
-    cudnn = pkgs.cudnn5_cudatoolkit75;
+    cudatoolkit = pkgs.cudatoolkit8;
+    cudnn = pkgs.cudnn51_cudatoolkit80;
     inherit (self) numpy scipy;
     pycuda = self.pycuda.override { inherit boost; };
     libgpuarray = self.libgpuarray-cuda.override {
@@ -30303,20 +30303,22 @@ in {
 
   Keras = buildPythonPackage rec {
     name = "Keras-${version}";
-    version = "1.0.3";
-    disabled = isPy3k;
+    version = "1.1.1";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/k/keras/${name}.tar.gz";
-      sha256 = "0wi826bvifvy12w490ghj1g45z5xb83q2cadqh425sg56p98khaq";
+      sha256 = "1di3phykbdya6jx0ddcp7flrlvbyqifqd6i39brgc6ai5vv6f6xy";
     };
 
+    # Tests fail without TensorFlow
+    doCheck = false;
+
     propagatedBuildInputs = with self; [
       six Theano pyyaml
     ];
 
     meta = {
-      description = "Deep Learning library for Theano and TensorFlow";
+      description = "High-level neural networks library for Theano and TensorFlow";
       homepage = "https://keras.io";
       license = licenses.mit;
       maintainers = with maintainers; [ NikolaMandic ];
