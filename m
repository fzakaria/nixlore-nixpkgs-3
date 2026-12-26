From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-nmap: 0.7.1 -> 0.8.3
Date: Sat, 26 Dec 2026 13:56:06 +0000
Message-ID: <607646.patch.1fe099f41dee@nixpkgs.nixlore.dev>
In-Reply-To: <607646@nixpkgs.nixlore.dev>
References: <607646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607646/commits/1fe099f41dee37ff39bffe3cf2fcdd3ca49763f4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-nmap/default.nix    | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/python-nmap/default.nix b/pkgs/development/python-modules/python-nmap/default.nix
index 85e44aac15ee..7273361c77b1 100644
--- a/pkgs/development/python-modules/python-nmap/default.nix
+++ b/pkgs/development/python-modules/python-nmap/default.nix
@@ -3,29 +3,30 @@
   buildPythonPackage,
   fetchPypi,
   nmap,
+  uv-build,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-nmap";
-  version = "0.7.1";
-  format = "setuptools";
+  version = "0.8.3";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-91r2uR3Y47DDH4adsyFj9iraaGlF5bfCX4S8D3+tO2Q=";
+    pname = "python_nmap";
+    inherit (finalAttrs) version;
+    hash = "sha256-NRearGQaRpV5hbzbJ+l74ySuQBWO5A/5Spxq9rI1uBM=";
   };
 
-  propagatedBuildInputs = [ nmap ];
+  pythonRelaxBuildSystem = true;
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace "universal=3" "universal=1"
-  '';
+  build-system = [ uv-build ];
+
+  buildInputs = [ nmap ];
 
   # Tests requires sudo and performs scans
   doCheck = false;
 
-  pythonImportsCheck = [ "nmap" ];
+  pythonImportsCheck = [ "python_nmap" ];
 
   meta = {
     description = "Python library which helps in using nmap";
@@ -39,4 +40,4 @@ buildPythonPackage rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
