From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] dep-scan: add fullTestSuite passthru.tests.pytest
Date: Thu, 31 Dec 2026 09:48:59 +0000
Message-ID: <609763.patch.c301a3ae3c7b@nixpkgs.nixlore.dev>
In-Reply-To: <609763@nixpkgs.nixlore.dev>
References: <609763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609763/commits/c301a3ae3c7b1f517d0a6669e9ba8a6eb9a5b788
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/de/dep-scan/package.nix | 59 ++++++++++++++++++++--------
 1 file changed, 43 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index 6de2d8fc25aa..4c50969c156f 100644
--- a/pkgs/by-name/de/dep-scan/package.nix
+++ b/pkgs/by-name/de/dep-scan/package.nix
@@ -6,14 +6,24 @@
   python3Packages,
   writableTmpDirAsHomeHook,
   cacert,
+  cargo,
   cdxgen,
+  cdxgen-golem,
+  cdxgen-kosi,
+  cdxgen-rusi,
+  dosai,
+  dotnetCorePackages,
+  edga,
   gitMinimal,
+  go,
   jq,
   oras,
   perl,
   runCommand,
+  rustc,
   versionCheckHook,
   dep-scan,
+  fullTestSuite ? false,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -64,12 +74,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   optional-dependencies = with python3Packages; {
+    ext = [ atom-tools ];
     mcp = [ mcp ] ++ mcp.optional-dependencies.cli;
   };
 
   nativeCheckInputs =
     with python3Packages;
     [
+      atom-tools
       cdxgen
       gitMinimal
       httpretty
@@ -80,11 +92,33 @@ python3Packages.buildPythonApplication (finalAttrs: {
       pytestCheckHook
       writableTmpDirAsHomeHook
     ]
-    ++ mcp.optional-dependencies.cli;
+    ++ mcp.optional-dependencies.cli
+    ++ lib.optionals fullTestSuite [
+      cargo
+      cdxgen-golem
+      cdxgen-kosi
+      cdxgen-rusi
+      dosai
+      dotnetCorePackages.sdk_11_0
+      edga
+      go
+      rustc
+    ];
 
   preCheck = ''
     export PATH="$out/bin:$PATH"
     export NO_COLOR=1
+  ''
+  + lib.optionalString fullTestSuite ''
+    export GOLEM_CMD="${lib.getExe cdxgen-golem}"
+    export GOCACHE="$TMPDIR/gocache"
+    export GOPATH="$TMPDIR/gopath"
+    # Keep GOFLAGS unset globally for test_golem_runner, but define it in
+    # golem_env so xbom_lib.golem lets go use real-cve-app/vendor offline.
+    substituteInPlace test/test_golem_integration.py \
+      --replace-fail \
+        'monkeypatch.setenv(golem_mod.GOLEM_BINARY_ENV, GOLEM_BIN)' \
+        'monkeypatch.setenv(golem_mod.GOLEM_BINARY_ENV, GOLEM_BIN); monkeypatch.setenv("GOFLAGS", "")'
   '';
 
   nativeInstallCheckInputs = [
@@ -98,20 +132,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonImportsCheck = [ "depscan" ];
 
   # Heavy test suite (~20 min), moved to passthru.tests.pytest
-  doCheck = false;
+  doCheck = fullTestSuite;
+
+  # test_v7_serve.py binds loopback sockets during pytest.
+  __darwinAllowLocalNetworking = fullTestSuite;
 
   disabledTests = [
     # Test is not present
     "test_query_metadata2"
     # AssertionError
     "test_validate_remote_url_accepts_plain_public_url"
-    # Requires unpackaged atom-tools
-    "test_golem_package_join_names_the_package_and_the_grain"
-    "test_golem_package_on_a_flow_that_reaches_an_endpoint_answers_likely"
-    "test_golem_package_without_flows_answers_unknown_not_unreachable"
-    "test_golem_weakness_finding_reads_the_join_answer"
-    "test_rusi_function_join_states_the_grain"
-    "test_rusi_material_in_no_endpoint_closure_answers_unknown_with_callers"
     # Requires optional blint >= 4.2.2
     "test_blints_own_functions_mark_the_overlay_hit_as_a_package_version"
     "test_why_states_the_suppressed_entries_and_the_rules_not_run"
@@ -123,8 +153,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_every_fixture_is_checked_out_without_line_ending_conversion"
     "test_every_command_of_a_guide_runs_and_says_what_the_page_quotes"
     "test_a_block_that_changes_the_repository_fails_even_when_the_text_hides_it"
-    # Requires cdx-audit with --offline/--private-namespace/--time-budget-minutes; nixpkgs ships cdxgen 13.7.0 without cdx-audit
-    "test_the_three_values_stay_out_of_the_scan_directory"
+    # Requires network access (queries live npm registry or crates.io via cargo/cdxgen)
+    "test_private_namespace_produces_a_dependency_confusion_finding"
+    "test_cdxgen_to_depscan_rustsec_app_end_to_end"
   ];
 
   # depscan --src shiftleft/scan-slim -o containertests -t docker
@@ -195,11 +226,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
             touch $out
           '';
-      # test_v7_serve.py binds loopback sockets during pytest.
-      pytest = dep-scan.overridePythonAttrs {
-        doCheck = true;
-        __darwinAllowLocalNetworking = true;
-      };
+      pytest = dep-scan.override { fullTestSuite = true; };
     };
   };
 
