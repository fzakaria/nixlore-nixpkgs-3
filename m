From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] python3Packages.ds-analysis-lib: enable full test suite
Date: Thu, 31 Dec 2026 09:48:58 +0000
Message-ID: <609763.patch.9e7539fcc0a9@nixpkgs.nixlore.dev>
In-Reply-To: <609763@nixpkgs.nixlore.dev>
References: <609763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609763/commits/9e7539fcc0a93699dbfc23c899e7d97882d5113d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/ds-analysis-lib/default.nix       | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/ds-analysis-lib/default.nix b/pkgs/development/python-modules/ds-analysis-lib/default.nix
index 00db24b225fe..5294e94dfff3 100644
--- a/pkgs/development/python-modules/ds-analysis-lib/default.nix
+++ b/pkgs/development/python-modules/ds-analysis-lib/default.nix
@@ -19,6 +19,7 @@
   toml,
 
   # test
+  atom-tools,
   writableTmpDirAsHomeHook,
   pytestCheckHook,
   pytest-cov-stub,
@@ -57,21 +58,12 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "analysis_lib" ];
 
   nativeCheckInputs = [
+    atom-tools
     writableTmpDirAsHomeHook
     pytestCheckHook
     pytest-cov-stub
   ];
 
-  disabledTests = [
-    # Requires unpackaged atom-tools
-    "test_golem_package_join_names_the_package_and_the_grain"
-    "test_golem_package_on_a_flow_that_reaches_an_endpoint_answers_likely"
-    "test_golem_package_without_flows_answers_unknown_not_unreachable"
-    "test_golem_weakness_finding_reads_the_join_answer"
-    "test_rusi_function_join_states_the_grain"
-    "test_rusi_material_in_no_endpoint_closure_answers_unknown_with_callers"
-  ];
-
   meta = {
     description = "Analysis library for owasp depscan";
     inherit (dep-scan.meta)
