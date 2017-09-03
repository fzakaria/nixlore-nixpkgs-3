From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python.pkgs.cligj: enable tests
Date: Sun, 03 Sep 2017 21:11:08 +0000
Message-ID: <28953.patch.e1eb89e3e10f@nixpkgs.nixlore.dev>
In-Reply-To: <28953@nixpkgs.nixlore.dev>
References: <28953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28953/commits/e1eb89e3e10f5cf6e438cdb9fb7da2df34a7da24
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cligj/default.nix           | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cligj/default.nix b/pkgs/development/python-modules/cligj/default.nix
index 12b597f36984..91b289e2ede7 100644
--- a/pkgs/development/python-modules/cligj/default.nix
+++ b/pkgs/development/python-modules/cligj/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, buildPythonPackage, fetchPypi,
-  click
+{ stdenv, buildPythonPackage, fetchFromGitHub
+, click, pytest, glibcLocales
 }:
 
 buildPythonPackage rec {
@@ -7,15 +7,23 @@ buildPythonPackage rec {
   version = "0.4.0";
   name = "${pname}-${version}";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0m1zic66nay2rymfa9krd3jfpyajxjnbmzw7c2q764aw9ychgb8j";
+  src = fetchFromGitHub {
+    owner = "mapbox";
+    repo = "cligj";
+    rev = version;
+    sha256 = "0fclxagxv23v75yiypb29a8sja23dakhvmx3blmxyhg2sci92sx8";
   };
 
   propagatedBuildInputs = [
     click
   ];
 
+  checkInputs = [ pytest glibcLocales ];
+
+  checkPhase = ''
+    LC_ALL=en_US.utf-8 pytest tests
+  '';
+
   meta = with stdenv.lib; {
     description = "Click params for commmand line interfaces to GeoJSON";
     homepage = https://github.com/mapbox/cligj;
