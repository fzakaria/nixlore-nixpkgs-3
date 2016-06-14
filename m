From: "artuuge" <artuuge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] enable the tests only for python older than 3.5
Date: Tue, 14 Jun 2016 23:03:11 +0000
Message-ID: <16236.patch.1a55add4ca36@nixpkgs.nixlore.dev>
In-Reply-To: <16236@nixpkgs.nixlore.dev>
References: <16236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16236/commits/1a55add4ca363ba2099dcd8edf47684d212903da
X-GitHub-Login: artuuge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycuda/default.nix | 3 +++
 pkgs/top-level/python-packages.nix                 | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pycuda/default.nix b/pkgs/development/python-modules/pycuda/default.nix
index df507f9b6ad0..c8be20bbe0a9 100644
--- a/pkgs/development/python-modules/pycuda/default.nix
+++ b/pkgs/development/python-modules/pycuda/default.nix
@@ -11,6 +11,7 @@
 , python
 , mkDerivation
 , stdenv
+, pythonOlder
 }:
 let
   compyte = import ./compyte.nix {
@@ -44,6 +45,8 @@ buildPythonPackage rec {
     ln -s ${compyte} $out/${python.sitePackages}/pycuda/compyte 
   '';
 
+  doCheck = pythonOlder "3.5";
+
   propagatedBuildInputs = [
     numpy
     pytools
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2411dcd105e0..b75b896d6b26 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7511,6 +7511,7 @@ in modules // {
   pycuda = callPackage ../development/python-modules/pycuda rec {
     cudatoolkit = pkgs.cudatoolkit75;
     inherit (pkgs.stdenv) mkDerivation;
+    inherit pythonOlder;
   };
 
   python-axolotl = buildPythonPackage rec {
@@ -7795,6 +7796,8 @@ in modules // {
       sha256 = "0g5w1cira1bl9f2ji11cbr9daj947nrfydydymjp4bbxbpl2jnaq";
     };
 
+    doCheck = pythonOlder "3.5";
+
     buildInputs = with self; [
       decorator
       appdirs
