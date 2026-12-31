From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] overturemaps: 2.2.0 -> 2.2.1
Date: Thu, 31 Dec 2026 02:07:21 +0000
Message-ID: <609681.patch.86a66b9a9aa2@nixpkgs.nixlore.dev>
In-Reply-To: <609681@nixpkgs.nixlore.dev>
References: <609681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609681/commits/86a66b9a9aa2dc2bcae84fa84b09f4bfafad4b11
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use disabledTestMarks = [ "integration" ] instead of disabling all of
tests/test_changelog.py and tests/test_gers.py so the new offline
changelog unit tests run during pytestCheckPhase.

Changelog: https://github.com/OvertureMaps/overturemaps-py/compare/v2.2.0...v2.2.1
---
 pkgs/by-name/ov/overturemaps/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ov/overturemaps/package.nix b/pkgs/by-name/ov/overturemaps/package.nix
index 0b26bbe3b84a..423c48f19b89 100644
--- a/pkgs/by-name/ov/overturemaps/package.nix
+++ b/pkgs/by-name/ov/overturemaps/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonPackage (finalAttrs: {
   pname = "overturemaps";
-  version = "2.2.0";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-xJDxpk2XYShhGVddR83OuEfw1nlNl9vVYfnNuH6kgmw=";
+    hash = "sha256-7MedwVfTEV3h/YkKx3gJfbCH3cPyFCWFT9BTxUF/nMQ=";
   };
 
   nativeBuildInputs = with python3Packages; [
@@ -42,10 +42,13 @@ python3Packages.buildPythonPackage (finalAttrs: {
       --replace-fail "testpaths = tests benchmarks" "testpaths = tests"
   '';
 
+  disabledTestMarks = [
+    # requires network
+    "integration"
+  ];
+
   disabledTestPaths = [
     # requires network
-    "tests/test_changelog.py"
-    "tests/test_gers.py"
     "tests/test_releases.py"
   ];
 
