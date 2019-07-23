From: =?utf-8?q?S=C3=A9bastien_Maret?= <sebastien.maret@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pythonPackages.pyregion: add checkPhase
Date: Tue, 23 Jul 2019 09:56:05 +0000
Message-ID: <65295.patch.d75e148c7e24@nixpkgs.nixlore.dev>
In-Reply-To: <65295@nixpkgs.nixlore.dev>
References: <65295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65295/commits/d75e148c7e24f58dab1fd0e0abd5198aba50b199
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyregion/default.nix       | 30 +++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyregion/default.nix b/pkgs/development/python-modules/pyregion/default.nix
index dda3a3cd161a..a2b0423e5584 100644
--- a/pkgs/development/python-modules/pyregion/default.nix
+++ b/pkgs/development/python-modules/pyregion/default.nix
@@ -1,18 +1,20 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, fetchpatch
 , pyparsing
 , numpy
 , cython
 , astropy
+, astropy-helpers
+, pytest
+, pytest-astropy
 }:
 
 buildPythonPackage rec {
   pname = "pyregion";
   version = "2.0";
 
-  doCheck = false; # tests require pytest-astropy
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "a8ac5f764b53ec332f6bc43f6f2193ca13e8b7d5a3fb2e20ced6b2ea42a9d094";
@@ -25,6 +27,30 @@ buildPythonPackage rec {
     astropy
   ];
 
+  # Upstream patch needed for the test to pass
+  patches = [
+    (fetchpatch {
+      name = "conftest-astropy-3-fix.patch";
+      url = "https://github.com/astropy/pyregion/pull/136.patch";
+      sha256 = "13yxjxiqnhjy9gh24hvv6pnwx7qic2mcx3ccr1igjrc3f881d59m";
+	  })
+	];
+
+  nativeBuildInputs = [ astropy-helpers ];
+
+  checkInputs = [ pytest pytest-astropy ];
+
+  # Disable automatic update of the astropy-helper module
+  postPatch = ''
+    substituteInPlace setup.cfg --replace "auto_use = True" "auto_use = False"
+  '';
+
+  # Tests must be run in the build directory
+  checkPhase = ''
+    cd build/lib.*
+    pytest
+  '';
+
   meta = with lib; {
     description = "Python parser for ds9 region files";
     homepage = https://github.com/astropy/pyregion;
