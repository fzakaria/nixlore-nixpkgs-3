From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] python3Packages.ds-analysis-lib: fix build for 7.0.0
Date: Thu, 31 Dec 2026 09:48:48 +0000
Message-ID: <609763.patch.6be26e3031e0@nixpkgs.nixlore.dev>
In-Reply-To: <609763@nixpkgs.nixlore.dev>
References: <609763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609763/commits/6be26e3031e05d199f60c3cc49becfea54b6e42c
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../ds-analysis-lib/default.nix               | 26 ++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ds-analysis-lib/default.nix b/pkgs/development/python-modules/ds-analysis-lib/default.nix
index edb038bdab7f..00db24b225fe 100644
--- a/pkgs/development/python-modules/ds-analysis-lib/default.nix
+++ b/pkgs/development/python-modules/ds-analysis-lib/default.nix
@@ -12,6 +12,8 @@
   cvss,
   ds-xbom-lib,
   jsonschema,
+  packageurl-python,
+  pyyaml,
   referencing,
   rich,
   toml,
@@ -22,12 +24,18 @@
   pytest-cov-stub,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ds-analysis-lib";
   inherit (dep-scan) version src;
   pyproject = true;
 
-  sourceRoot = "${src.name}/packages/analysis-lib";
+  sourceRoot = "${finalAttrs.src.name}/packages/analysis-lib";
+
+  postPatch = ''
+    # Upstream omits nested atom and plugins schema subdirectories from package-data.
+    substituteInPlace pyproject.toml \
+      --replace-fail '"analysis_lib.evidence" = ["schemas/*.json"]' '"analysis_lib.evidence" = ["schemas/*.json", "schemas/*/*.json"]'
+  '';
 
   build-system = [
     setuptools
@@ -39,6 +47,8 @@ buildPythonPackage rec {
     cvss
     ds-xbom-lib
     jsonschema
+    packageurl-python
+    pyyaml
     referencing
     rich
     toml
@@ -52,6 +62,16 @@ buildPythonPackage rec {
     pytest-cov-stub
   ];
 
+  disabledTests = [
+    # Requires unpackaged atom-tools
+    "test_golem_package_join_names_the_package_and_the_grain"
+    "test_golem_package_on_a_flow_that_reaches_an_endpoint_answers_likely"
+    "test_golem_package_without_flows_answers_unknown_not_unreachable"
+    "test_golem_weakness_finding_reads_the_join_answer"
+    "test_rusi_function_join_states_the_grain"
+    "test_rusi_material_in_no_endpoint_closure_answers_unknown_with_callers"
+  ];
+
   meta = {
     description = "Analysis library for owasp depscan";
     inherit (dep-scan.meta)
@@ -61,4 +81,4 @@ buildPythonPackage rec {
       teams
       ;
   };
-}
+})
