From: "artuuge" <artuuge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] switch to the default versions of numpy and scipy in libgpuarray-cuda
Date: Sun, 05 Jun 2016 13:57:31 +0000
Message-ID: <15997.patch.bc41a7d55139@nixpkgs.nixlore.dev>
In-Reply-To: <15997@nixpkgs.nixlore.dev>
References: <15997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15997/commits/bc41a7d55139c12acc9fc9005183963bfedf145d
X-GitHub-Login: artuuge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libgpuarray/cuda/default.nix          | 9 +--------
 pkgs/top-level/python-packages.nix                       | 3 +--
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/libgpuarray/cuda/default.nix b/pkgs/development/python-modules/libgpuarray/cuda/default.nix
index 6934d9bfe6f4..91dfb9b625b9 100644
--- a/pkgs/development/python-modules/libgpuarray/cuda/default.nix
+++ b/pkgs/development/python-modules/libgpuarray/cuda/default.nix
@@ -18,14 +18,7 @@
 , python
 , cudatoolkit
 , nvidia_x11
-, setuptools
 }: 
-let
-  scipy_numpy = scipy.override (let inherit numpy; in {
-    passthru = { blas = numpy.blas; };
-    propagatedBuildInputs = [ numpy.blas numpy ] ++ [ python setuptools ];
-  });
-in
 buildPythonPackage rec {
   name = "libgpuarray-cuda-${version}";
   version = "-9998.0"; 
@@ -104,7 +97,7 @@ EOF
 
   propagatedBuildInputs = [
     numpy
-    scipy_numpy
+    scipy
     nose
     six
     Mako
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13154ea57e3c..47677113ae92 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11891,8 +11891,7 @@ in modules // {
   });
 
   libgpuarray-cuda = callPackage ../development/python-modules/libgpuarray/cuda/default.nix rec {
-    numpy = self.numpy_1_10;
-    inherit (self) scipy;
+    inherit (self) numpy scipy;
     inherit (pkgs.linuxPackages) nvidia_x11;
     cudatoolkit = pkgs.cudatoolkit75;
     clblas = pkgs.clblas-cuda;
