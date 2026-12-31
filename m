From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.scancode-toolkit: 32.5.0 -> 33.0.0
Date: Thu, 31 Dec 2026 13:29:15 +0000
Message-ID: <609829.patch.da52c2334ae9@nixpkgs.nixlore.dev>
In-Reply-To: <609829@nixpkgs.nixlore.dev>
References: <609829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609829/commits/da52c2334ae97e10039bfb9bec400d086f6bc8c7
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../scancode-toolkit/default.nix              | 44 ++++++++++++++-----
 1 file changed, 34 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
index 02f21fe77249..c801a6502210 100644
--- a/pkgs/development/python-modules/scancode-toolkit/default.nix
+++ b/pkgs/development/python-modules/scancode-toolkit/default.nix
@@ -10,6 +10,7 @@
   colorama,
   commoncode,
   container-inspector,
+  cyseq,
   debian-inspector,
   dparse2,
   extractcode,
@@ -18,6 +19,7 @@
   fasteners,
   fetchPypi,
   fingerprints,
+  flot,
   ftfy,
   gemfileparser2,
   html5lib,
@@ -28,11 +30,13 @@
   jinja2,
   jsonstreams,
   license-expression,
+  licensedcode-index,
   lxml,
   markupsafe,
   multiregex,
+  normality,
   packageurl-python,
-  packaging,
+  packvers,
   parameter-expansion-patched,
   pefile,
   pip-requirements-parser,
@@ -46,12 +50,12 @@
   pygments,
   pymaven-patch,
   pytestCheckHook,
+  python,
   requests,
   saneyaml,
-  setuptools,
   spdx-tools,
   text-unidecode,
-  toml,
+  tomli,
   typecode,
   typecode-libmagic,
   urlpy,
@@ -61,20 +65,31 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scancode-toolkit";
-  version = "32.5.0";
+  version = "33.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "scancode_toolkit";
     inherit (finalAttrs) version;
-    hash = "sha256-WXAZCk0aRmKb1UU1ud95mZFHAMC9U+gDRd9w7TZTVSA=";
+    hash = "sha256-+DIfM0fpezPqHjlWtgdCvpOsjZkThZx6WPDq7oAPGAA=";
   };
 
   patches = [ ./0001-remove-add_hookspecs-call-incompatible-with-pluggy-1.4.patch ];
 
+  postPatch = ''
+    cp pyproject-scancode-toolkit.toml pyproject.toml
+  '';
+
   dontConfigure = true;
 
-  build-system = [ setuptools ];
+  build-system = [ flot ];
+
+  pythonRelaxDeps = [
+    "fingerprints"
+    "normality"
+    "pluggy"
+    "spdx-tools"
+  ];
 
   dependencies = [
     attrs
@@ -86,6 +101,7 @@ buildPythonPackage (finalAttrs: {
     colorama
     commoncode
     container-inspector
+    cyseq
     debian-inspector
     dparse2
     extractcode
@@ -103,11 +119,13 @@ buildPythonPackage (finalAttrs: {
     jinja2
     jsonstreams
     license-expression
+    licensedcode-index
     lxml
     markupsafe
     multiregex
+    normality
     packageurl-python
-    packaging
+    packvers
     parameter-expansion-patched
     pefile
     pip-requirements-parser
@@ -124,7 +142,7 @@ buildPythonPackage (finalAttrs: {
     saneyaml
     spdx-tools
     text-unidecode
-    toml
+    tomli
     typecode
     typecode-libmagic
     urlpy
@@ -135,9 +153,15 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  # Pre-generating license index
+  preCheck = ''
+    export SCANCODE_LICENSE_INDEX_CACHE="${licensedcode-index}/${python.sitePackages}/licensedcode/data/cache"
+  '';
+
+  # Link the pre-built license index into scancode's own package tree so
+  # scancode_config finds it instead of trying to mkdir in the read-only store.
   postInstall = ''
-    $out/bin/scancode-reindex-licenses
+    ln -s ${licensedcode-index}/${python.sitePackages}/licensedcode/data \
+      $out/${python.sitePackages}/licensedcode/data
   '';
 
   pythonImportsCheck = [ "scancode" ];
