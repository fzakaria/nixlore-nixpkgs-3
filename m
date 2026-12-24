From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python3Packages.readme-renderer: 45.0 -> 46.0, correct optional-dependencies, fail hard if optional dependencies are missing
Date: Thu, 24 Dec 2026 09:42:07 +0000
Message-ID: <606832.patch.ea94171a9526@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/ea94171a9526c418483716bbe85f962541e8f0c6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094207.P3jOdP7iMV7clhBIPpqvpZj0_fH5oh8xvcK2z7TMnqs@z>

Changelog: https://github.com/pypa/readme_renderer/releases/tag/46.0
(cherry picked from commit 1100eda2efac4d81a56fcf43ee91dda2ddff858e)
---
 .../readme-renderer/default.nix               | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/readme-renderer/default.nix b/pkgs/development/python-modules/readme-renderer/default.nix
index e4ad80da6d54..3dc63699251c 100644
--- a/pkgs/development/python-modules/readme-renderer/default.nix
+++ b/pkgs/development/python-modules/readme-renderer/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  cmarkgfm,
+  comrak,
   docutils,
   fetchPypi,
   nh3,
@@ -12,15 +12,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "readme-renderer";
-  version = "45.0";
+  version = "46.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "readme_renderer";
     inherit (finalAttrs) version;
-    hash = "sha256-AwqPrHSQT4+6Ea0btpZOP3boltx+XnHxavGQyQVmltE=";
+    hash = "sha256-rz6WSRT2MQoz/2e3KkvdlAvtjXw73s0tFPQO3yhL/pA=";
   };
 
+  postPatch = ''
+    # fail hard, if optional dependencies are missing
+    substituteInPlace tests/test_cli.py \
+      --replace-fail 'pytest.importorskip("comrak")' "import comrak"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -30,7 +36,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   optional-dependencies = {
-    md = [ cmarkgfm ];
+    md = [ comrak ];
   };
 
   nativeCheckInputs = [
@@ -38,11 +44,6 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
-  disabledTests = [
-    "test_rst_fixtures"
-    "test_rst_008.rst"
-  ];
-
   pythonImportsCheck = [ "readme_renderer" ];
 
   meta = {
