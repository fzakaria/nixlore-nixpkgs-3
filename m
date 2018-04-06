From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] pytorch: Build with joined cudatoolkit
Date: Fri, 06 Apr 2018 21:28:41 +0000
Message-ID: <38530.patch.90456d7629d1@nixpkgs.nixlore.dev>
In-Reply-To: <38530@nixpkgs.nixlore.dev>
References: <38530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38530/commits/90456d7629d13612edeaf9a845c1162192b6c6fb
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to #30058 for TensorFlow.

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/development/python-modules/pytorch/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
index 6a9d943494c5..c67d9696a696 100644
--- a/pkgs/development/python-modules/pytorch/default.nix
+++ b/pkgs/development/python-modules/pytorch/default.nix
@@ -1,13 +1,19 @@
 { buildPythonPackage,
   cudaSupport ? false, cudatoolkit ? null, cudnn ? null,
   fetchFromGitHub, lib, numpy, pyyaml, cffi, cmake,
-  git, stdenv,
+  git, stdenv, symlinkJoin,
   utillinux, which }:
 
 assert cudnn == null || cudatoolkit != null;
 assert !cudaSupport || cudatoolkit != null;
 
-buildPythonPackage rec {
+let
+  cudatoolkit_joined = symlinkJoin {
+    name = "${cudatoolkit.name}-unsplit";
+    paths = [ cudatoolkit.out cudatoolkit.lib ];
+  };
+
+in buildPythonPackage rec {
   version = "0.3.0";
   pname = "pytorch";
   name = "${pname}-${version}";
@@ -32,7 +38,7 @@ buildPythonPackage rec {
      numpy.blas
      utillinux
      which
-  ] ++ lib.optionals cudaSupport [cudatoolkit cudnn];
+  ] ++ lib.optionals cudaSupport [cudatoolkit_joined cudnn];
 
   propagatedBuildInputs = [
     cffi
