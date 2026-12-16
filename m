From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dwdwfsapi: migrate to finalAttrs
Date: Wed, 16 Dec 2026 19:44:04 +0000
Message-ID: <603379.patch.985d4da3d6b1@nixpkgs.nixlore.dev>
In-Reply-To: <603379@nixpkgs.nixlore.dev>
References: <603379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603379/commits/985d4da3d6b1215ce81361b45e7d7b3d88a9005a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dwdwfsapi/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dwdwfsapi/default.nix b/pkgs/development/python-modules/dwdwfsapi/default.nix
index b2335bd33f44..eeb97c9f08ca 100644
--- a/pkgs/development/python-modules/dwdwfsapi/default.nix
+++ b/pkgs/development/python-modules/dwdwfsapi/default.nix
@@ -7,13 +7,13 @@
   ciso8601,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dwdwfsapi";
   version = "1.2.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-NuXpSZS8a9kte5b32Nf1hkr2Q4pRputVOdlXICQ7r+I=";
   };
 
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python client to retrieve data provided by DWD via their geoserver WFS API";
     homepage = "https://github.com/stephan192/dwdwfsapi";
-    changelog = "https://github.com/stephan192/dwdwfsapi/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/stephan192/dwdwfsapi/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
   };
-}
+})
