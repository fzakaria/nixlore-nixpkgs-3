From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pytorch: fix CUDA support
Date: Mon, 11 Mar 2019 19:48:56 +0000
Message-ID: <57438.patch.3f290ebb6684@nixpkgs.nixlore.dev>
In-Reply-To: <57438@nixpkgs.nixlore.dev>
References: <57438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57438/commits/3f290ebb6684467b9aefce15d284d49325b237f7
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes CUDA support when building with `allowUnfree = true` and `cudaSupport = true`. The previous change to pytorch.nix
built, but at runtime cuda support didn't work.

This is a work in progress, the test-suite still doesn't find CUDA, so no CUDA-tests are made of the compiled package.
Also the list of packages in `nativeBuildInputs` and `propagatedBuildInputs` are probably wrong, due to a lack of understanding from my side.
---
 pkgs/development/python-modules/pytorch/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
index 7c45659220cb..32b9b87b099e 100644
--- a/pkgs/development/python-modules/pytorch/default.nix
+++ b/pkgs/development/python-modules/pytorch/default.nix
@@ -79,20 +79,19 @@ in buildPythonPackage rec {
 
   nativeBuildInputs = [
      cmake
+     numpy.blas
      utillinux
      which
-  ];
-
-  buildInputs = [
-     numpy.blas
   ] ++ lib.optionals cudaSupport [ cudatoolkit_joined cudnn ]
     ++ lib.optionals stdenv.isLinux [ numactl ];
 
   propagatedBuildInputs = [
     cffi
+    numpy.blas
     numpy
     pyyaml
-  ] ++ lib.optional (pythonOlder "3.5") typing;
+  ] ++ lib.optional (pythonOlder "3.5") typing
+    ++ lib.optionals cudaSupport [ cudatoolkit_joined cudnn ];
 
   checkInputs = [ hypothesis ];
   checkPhase = ''
