From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python.pkgs.geopandas: fix tests
Date: Sun, 03 Sep 2017 21:11:06 +0000
Message-ID: <28953.patch.1dbe68a5e8d5@nixpkgs.nixlore.dev>
In-Reply-To: <28953@nixpkgs.nixlore.dev>
References: <28953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28953/commits/1dbe68a5e8d52a70d815671023566058a14c70fc
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geopandas/default.nix      | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/geopandas/default.nix b/pkgs/development/python-modules/geopandas/default.nix
index c048f9d01ed6..f8f54e0e4294 100644
--- a/pkgs/development/python-modules/geopandas/default.nix
+++ b/pkgs/development/python-modules/geopandas/default.nix
@@ -1,16 +1,24 @@
-{ stdenv, buildPythonPackage, fetchPypi,
-  pandas, shapely, fiona, descartes, pyproj }:
+{ stdenv, buildPythonPackage, fetchFromGitHub
+, pandas, shapely, fiona, descartes, pyproj
+, pytest }:
 
 buildPythonPackage rec {
-  pname = "geopandas";
+  name = "geopandas-${version}";
   version = "0.3.0";
-  name = "${pname}-${version}";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "02wj58aqyq1nr0axz2vci72zvpkmalrj570lrndqqvai7qmb6fz6";
+  src = fetchFromGitHub {
+    owner = "geopandas";
+    repo = "geopandas";
+    rev = "v${version}";
+    sha256 = "0maafafr7sjjmlg2f19bizg06c8a5z5igmbcgq6kgmi7rklx8xxz";
   };
 
+  checkInputs = [ pytest ];
+
+  checkPhase = ''
+    py.test geopandas
+  '';
+
   propagatedBuildInputs = [
     pandas
     shapely
