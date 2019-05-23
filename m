From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/80] Cross-compile support for setuptools
Date: Thu, 23 May 2019 20:54:49 +0000
Message-ID: <61972.patch.a8c76eb5966f@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/a8c76eb5966f1bc852fcb1dda58d9b5160eeade4
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/setuptools/default.nix         | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index b61af72909ff..a316312c42d6 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -3,10 +3,20 @@
 , python
 , wrapPython
 , unzip
+, lib
 }:
 
+let isCross = stdenv.buildPlatform != stdenv.hostPlatform;
+
+    crossSetup = lib.optionalString isCross ''
+      export PYTHONXCPREFIX=${python}
+      export CROSS_COMPILE=${stdenv.cc.targetPrefix}
+      export CC=${stdenv.cc}
+      export LDSHARED="${stdenv.cc} -shared"
+    '';
+
 # Should use buildPythonPackage here somehow
-stdenv.mkDerivation rec {
+in stdenv.mkDerivation rec {
   pname = "setuptools";
   version = "40.2.0";
   name = "${python.libPrefix}-${pname}-${version}";
@@ -24,7 +34,8 @@ stdenv.mkDerivation rec {
       dst=$out/${python.sitePackages}
       mkdir -p $dst
       export PYTHONPATH="$dst:$PYTHONPATH"
-      ${python.interpreter} setup.py install --prefix=$out
+      ${crossSetup}
+      ${python.nativePython.interpreter} setup.py install --prefix=$out
       wrapPythonPrograms
   '';
 
