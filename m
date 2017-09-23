From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python.pkgs.ephem: enable tests for python2 at least
Date: Sat, 23 Sep 2017 17:26:53 +0000
Message-ID: <29710.patch.03d0c15c3f7e@nixpkgs.nixlore.dev>
In-Reply-To: <29710@nixpkgs.nixlore.dev>
References: <29710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29710/commits/03d0c15c3f7ebf4d208a8b8632ab6a794b02660f
X-GitHub-Login: chrisrosset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ephem/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ephem/default.nix b/pkgs/development/python-modules/ephem/default.nix
index 76a2ae88d1cf..231a52c9d7a7 100644
--- a/pkgs/development/python-modules/ephem/default.nix
+++ b/pkgs/development/python-modules/ephem/default.nix
@@ -1,4 +1,5 @@
-{ lib, buildPythonPackage, python, fetchPypi }:
+{ stdenv, buildPythonPackage, fetchPypi, isPy3k
+, glibcLocales, pytest }:
 
 buildPythonPackage rec {
   pname = "ephem";
@@ -10,12 +11,19 @@ buildPythonPackage rec {
     sha256 = "7a4c82b1def2893e02aec0394f108d24adb17bd7b0ca6f4bc78eb7120c0212ac";
   };
 
+  patchFlags = "-p0";
+  checkInputs = [ pytest glibcLocales ];
+  # JPLTest uses assets not distributed in package
+  checkPhase = ''
+    LC_ALL="en_US.UTF-8" py.test --pyargs ephem.tests -k "not JPLTest"
+  '';
+
   # Unfortunately, the tests are broken for Python 3 in 3.7.6.0. They have been
   # fixed in https://github.com/brandon-rhodes/pyephem/commit/c8633854e2d251a198b0f701d0528b508baa2411
   # but there has not been a new release since then.
-  doCheck = false;
+  doCheck = !isPy3k;
 
-  meta = with lib; {
+  meta = with stdenv.lib; {
     description = "Compute positions of the planets and stars";
     homepage = https://pypi.python.org/pypi/ephem/;
     license = licenses.lgpl3;
