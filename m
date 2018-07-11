From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: fix by using python-enabled boost
Date: Wed, 11 Jul 2018 01:56:50 +0000
Message-ID: <43312.patch.e791a3c01485@nixpkgs.nixlore.dev>
In-Reply-To: <43312@nixpkgs.nixlore.dev>
References: <43312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43312/commits/e791a3c014858dc160fc205d6232a1a2f5c3291f
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/freecad/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
index 8001080a170a..73363a4e2880 100644
--- a/pkgs/applications/graphics/freecad/default.nix
+++ b/pkgs/applications/graphics/freecad/default.nix
@@ -7,6 +7,11 @@ assert mpi != null;
 
 let
   pythonPackages = python27Packages;
+  boost_py = boost.override {
+    inherit (pythonPackages) python;
+    enablePython = true;
+  };
+
 in stdenv.mkDerivation rec {
   name = "freecad-${version}";
   version = "0.17";
@@ -19,7 +24,7 @@ in stdenv.mkDerivation rec {
   buildInputs = with pythonPackages; [ cmake coin3d xercesc ode eigen qt4 opencascade gts
     zlib  swig gfortran soqt libf2c makeWrapper  mpi vtk hdf5 medfile
   ] ++ (with pythonPackages; [
-    matplotlib pycollada pyside pysideShiboken pysideTools pivy python boost
+    matplotlib pycollada pyside pysideShiboken pysideTools pivy python boost_py
   ]);
 
   patches = [
