From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.awkward: 0.4.4 -> 0.5.2 fix broken package
Date: Sun, 02 Dec 2018 13:28:05 +0000
Message-ID: <51388.patch.1cbfd6fc7bf6@nixpkgs.nixlore.dev>
In-Reply-To: <51388@nixpkgs.nixlore.dev>
References: <51388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51388/commits/1cbfd6fc7bf63b8b6ae3511b5324b39fe0df6d60
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/awkward/default.nix            | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
index c75b318ddc20..24d74f1d44fc 100644
--- a/pkgs/development/python-modules/awkward/default.nix
+++ b/pkgs/development/python-modules/awkward/default.nix
@@ -1,23 +1,28 @@
-{ stdenv
+{ lib
 , buildPythonPackage
 , fetchPypi
 , numpy
+, pytestrunner
+, pytest
+, h5py
 }:
 
 buildPythonPackage rec {
-  version = "0.4.4";
   pname = "awkward";
+  version = "0.5.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "08ce07d564e381e70dd38c6bf241fa303b09b408b02db648ff91f354f01e7439";
+    sha256 = "bc824882f80ae07d442a011eb6d14a6fce581e022d4ff6c73d89d93c832ee3cc";
   };
 
+  buildInputs = [ pytestrunner h5py ];
+  checkInputs = [ pytest ];
   propagatedBuildInputs = [ numpy ];
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
+    description = "Manipulate jagged, chunky, and/or bitmasked arrays as easily as Numpy.";
     homepage = https://github.com/scikit-hep/awkward-array;
-    description = "Manipulate jagged, chunky, and/or bitmasked arrays as easily as Numpy";
     license = licenses.bsd3;
     maintainers = [ maintainers.costrouc ];
   };
