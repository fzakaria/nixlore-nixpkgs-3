From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] overturemaps: 2.1.1 -> 2.2.0
Date: Tue, 22 Dec 2026 03:46:57 +0000
Message-ID: <605841.patch.cc7933963759@nixpkgs.nixlore.dev>
In-Reply-To: <605841@nixpkgs.nixlore.dev>
References: <605841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605841/commits/cc7933963759da92ec66dba9dcdbd754f0fca20c
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v2.1.2 replaced orjson with msgspec due to orjson CVEs: CVE-2026-111182,
CVE-2026-111186, CVE-2026-111189, CVE-2026-120506.

Changelog: https://github.com/OvertureMaps/overturemaps-py/compare/v2.1.1...v2.2.0
---
 pkgs/by-name/ov/overturemaps/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ov/overturemaps/package.nix b/pkgs/by-name/ov/overturemaps/package.nix
index 3f56ac6b79ff..0b26bbe3b84a 100644
--- a/pkgs/by-name/ov/overturemaps/package.nix
+++ b/pkgs/by-name/ov/overturemaps/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonPackage (finalAttrs: {
   pname = "overturemaps";
-  version = "2.1.1";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-yM2vMwJx40j3Bmb+X94UqfFSA3tZcT4fw1WrSbQknZo=";
+    hash = "sha256-xJDxpk2XYShhGVddR83OuEfw1nlNl9vVYfnNuH6kgmw=";
   };
 
   nativeBuildInputs = with python3Packages; [
@@ -21,8 +21,8 @@ python3Packages.buildPythonPackage (finalAttrs: {
   dependencies = with python3Packages; [
     click
     colorama
+    msgspec
     numpy
-    orjson
     pyarrow
     pyfiglet
     shapely
