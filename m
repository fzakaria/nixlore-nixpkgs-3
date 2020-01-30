From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] libcint: add pythonPackages.pyscf build flags
Date: Thu, 30 Jan 2020 16:03:49 +0000
Message-ID: <78872.patch.7952bb597f23@nixpkgs.nixlore.dev>
In-Reply-To: <78872@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872/commits/7952bb597f233e73dabeb13f078f9b22119d47b7
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, libcint is only used for PySCF, so this just corrects
the build flags that it should have to build properly for that.
---
 pkgs/development/libraries/libcint/default.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libcint/default.nix b/pkgs/development/libraries/libcint/default.nix
index e56583e45ba9..49f96a035f6f 100644
--- a/pkgs/development/libraries/libcint/default.nix
+++ b/pkgs/development/libraries/libcint/default.nix
@@ -1,10 +1,11 @@
 { stdenv
 , lib
 , fetchFromGitHub
+, fetchpatch
 , cmake
 , openblas
   # Check Inputs
-, python2
+, python
 }:
 
 stdenv.mkDerivation rec {
@@ -24,11 +25,22 @@ stdenv.mkDerivation rec {
     "-DENABLE_TEST=1"
     "-DQUICK_TEST=1"
     "-DCMAKE_INSTALL_PREFIX=" # ends up double-adding /nix/store/... prefix, this avoids issue
+    "-DWITH_F12=1"
+    "-DWITH_RANGE_COULOMB=1"
+    "-DWITH_COULOMB_ERF=1"
+  ];
+
+  patches = [
+    (fetchpatch {
+      name = "libcint-python3-test-syntax-patch";
+      url = "http://patch-diff.githubusercontent.com/raw/sunqm/libcint/pull/33.patch";
+      sha256 = "1pg9rz8vffijl3kkk6f4frsivd7m2gp2k44llzkaajav4m5q8q4a";
+    })
   ];
 
   doCheck = true;
-  # Test syntax (like print statements) is written in python2. Fixed when #33 merged: https://github.com/sunqm/libcint/pull/33
-  checkInputs = [ python2.pkgs.numpy ];
+
+  checkInputs = [ python.pkgs.numpy ];
 
   meta = with lib; {
     description = "General GTO integrals for quantum chemistry";
