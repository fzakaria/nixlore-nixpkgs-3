From: =?utf-8?q?S=C3=A9bastien_Maret?= <sebastien.maret@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] pythonPackages.aplpy: add checkPhase
Date: Tue, 23 Jul 2019 09:56:04 +0000
Message-ID: <65295.patch.c90cdf77999d@nixpkgs.nixlore.dev>
In-Reply-To: <65295@nixpkgs.nixlore.dev>
References: <65295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65295/commits/c90cdf77999da9ae0dbe71efafc2eb45347e398b
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aplpy/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aplpy/default.nix b/pkgs/development/python-modules/aplpy/default.nix
index a173a58032d9..9710dc9f9a65 100644
--- a/pkgs/development/python-modules/aplpy/default.nix
+++ b/pkgs/development/python-modules/aplpy/default.nix
@@ -11,14 +11,14 @@
 , pillow
 , scikitimage
 , shapely
+, pytest
+, pytest-astropy
 }:
 
 buildPythonPackage rec {
   pname = "aplpy";
   version = "2.0.3";
 
-  doCheck = false; # tests require pytest-astropy
-
   src = fetchPypi {
     pname = "APLpy";
     inherit version;
@@ -28,7 +28,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     numpy
     astropy
-    astropy-helpers
     matplotlib
     reproject
     pyavm
@@ -38,11 +37,21 @@ buildPythonPackage rec {
     shapely
   ];
 
+  nativeBuildInputs = [ astropy-helpers ];
+
+  checkInputs = [ pytest pytest-astropy ];
+
   # Disable automatic update of the astropy-helper module
   postPatch = ''
     substituteInPlace setup.cfg --replace "auto_use = True" "auto_use = False"
   '';
 
+  # Tests must be run in the build directory
+  checkPhase = ''
+    cd build/lib
+    pytest
+  '';
+
   meta = with lib; {
     description = "The Astronomical Plotting Library in Python";
     homepage = http://aplpy.github.io;
