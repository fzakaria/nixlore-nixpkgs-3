From: =?utf-8?q?Danie=CC=88l_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.tensorflow: fix build with CUDA
Date: Thu, 26 Sep 2019 11:39:12 +0000
Message-ID: <69509.patch.57e760f3d6aa@nixpkgs.nixlore.dev>
In-Reply-To: <69509@nixpkgs.nixlore.dev>
References: <69509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69509/commits/57e760f3d6aa3065dda90e53c2edfadb5636e768
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Tensorflow package fails to build for two reasons:

1. The hash for Tensorflow with CUDA support mismatches.
2. With GCC 8, the build fails with the following error:

/nix/store/b2svf6rl14n8yvfzb6r1yl8snbz1mblp-cudatoolkit-10.0.130-merged/bin/..//include/crt/host_config.h:129:2:
error: #error -- unsupported GNU version! gcc versions later than 7 are
not supported!

This change fixes both issues.
---
 .../python-modules/tensorflow/default.nix            | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 7f6952e8fe54..6a629ea2f720 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, pkgs, buildBazelPackage, lib, fetchFromGitHub, fetchpatch, symlinkJoin
+{ stdenv, gcc7Stdenv, pkgs, buildBazelPackage, lib, fetchFromGitHub
+, fetchpatch, symlinkJoin
 # Python deps
 , buildPythonPackage, isPy3k, pythonOlder, pythonAtLeast, python
 # Python libraries
@@ -76,7 +77,12 @@ let
     mock
   ]);
 
-  bazel-build = buildBazelPackage {
+  bazel-build = buildBazelPackage.override {
+    stdenv = if cudaSupport then
+      gcc7Stdenv
+    else
+      stdenv;
+  } {
     name = "${pname}-${version}";
 
     src = fetchFromGitHub {
@@ -264,7 +270,7 @@ let
 
       # cudaSupport causes fetch of ncclArchive, resulting in different hashes
       sha256 = if cudaSupport then
-        "196pm3ynfafqlcxah07hkvphf536hpix1ydgsynr1yg08aynlvvx"
+        "12bgxq4arxacak4h2lynbz44yqzwjz2aq361z4bgz48c4mk31agd"
       else
         "138r85n27ijzwxfwb5pcfyb79v14368jpckw0vmciz6pwf11bd9g";
     };
