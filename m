From: "Yuri Aisaka" <yuri.aisaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove test dependencies
Date: Fri, 16 Feb 2018 06:14:21 +0000
Message-ID: <35027.patch.57b06106c1ce@nixpkgs.nixlore.dev>
In-Reply-To: <35027@nixpkgs.nixlore.dev>
References: <35027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35027/commits/57b06106c1ceffc262387b92be27a2086d609ea4
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pybind11/default.nix | 11 ++++-------
 pkgs/top-level/all-packages.nix                 |  4 +---
 2 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/pybind11/default.nix b/pkgs/development/libraries/pybind11/default.nix
index edc0d3324d6f..d7bca0de2498 100644
--- a/pkgs/development/libraries/pybind11/default.nix
+++ b/pkgs/development/libraries/pybind11/default.nix
@@ -1,7 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake
-# test deps
-, catch, python, pytest, numpy, eigen
-}:
+{ stdenv, fetchFromGitHub, cmake, python }:
 
 stdenv.mkDerivation rec {
   name = "pybind-${version}";
@@ -13,12 +10,12 @@ stdenv.mkDerivation rec {
     sha256 = "0x71i1n5d02hjbdcnkscrwxs9pb8kplmdpqddhsimabfp84fip48";
   };
 
-  nativeBuildInputs = [ cmake catch pytest eigen numpy ];
+  nativeBuildInputs = [ cmake ];
 
   # disable tests as some tests (test_embed/test_interpreter) are failing at the moment
   cmakeFlags = [
-    "-DPYTHON_EXECUTABLE=${python.interpreter}"
-    "-DPYBIND11_TEST=0"
+     "-DPYTHON_EXECUTABLE=${python.interpreter}"
+     "-DPYBIND11_TEST=0"
   ];
   doCheck = false;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b779341ecb57..eae3a25b3d09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10697,9 +10697,7 @@ with pkgs;
 
   pugixml = callPackage ../development/libraries/pugixml { };
 
-  pybind11 = callPackage ../development/libraries/pybind11 {
-    inherit (python3Packages) python pytest numpy;
-  };
+  pybind11 = callPackage ../development/libraries/pybind11 { };
 
   re2 = callPackage ../development/libraries/re2 { };
 
