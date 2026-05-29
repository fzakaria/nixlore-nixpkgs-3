From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] python3Packages.unittestCheckHook: add passthru.tests
Date: Fri, 29 May 2026 05:29:13 +0000
Message-ID: <525430.patch.a031929405d3@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/a031929405d39a5b27f9324918a4cab26f20ed55
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test structural flag specification.
---
 .../interpreters/python/hooks/default.nix     | 66 ++++++++++++++++++-
 1 file changed, 65 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index afe3f132ac64..b9e41538837b 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -485,12 +485,76 @@ in
   ) { };
 
   unittestCheckHook = callPackage (
-    { makePythonHook }:
+    {
+      testers,
+      makePythonHook,
+      khanaa,
+    }:
     makePythonHook {
       name = "unittest-check-hook";
       substitutions = {
         inherit pythonCheckInterpreter;
       };
+      passthru = {
+        tests =
+          let
+            test-khanaa = khanaa.overrideAttrs (
+              finalAttrs: previousAttrs: {
+                pname = "test-unittestCheckHook-khanaa";
+                doInstallCheck = true;
+                dontCheckPythonMetadata = true;
+              }
+            );
+          in
+          rec {
+            inherit test-khanaa;
+            test-khanaa-dontUseUnittestDiscover-enabledTestPaths = test-khanaa.overrideAttrs {
+              pname = "test-unittestCheckHook-khanaa-dontUseUnittestDiscover-enabledTestPaths";
+              dontUseUnittestDiscover = true;
+              enabledTestPaths = [
+                "tests/test_*n.py"
+                "tests.test_homophone"
+              ];
+            };
+            test-khanaa-dontUseUnittestDiscover-enabledTestPaths-null = testers.testBuildFailure' {
+              drv = test-khanaa-dontUseUnittestDiscover-enabledTestPaths.overrideAttrs {
+                pname = "test-unittestCheckHook-khanaa-dontUseUnittestDiscover-enabledTestPaths-null";
+                enabledTestPaths = null;
+              };
+              expectedBuilderLogEntries = [
+                "non-empty enabledTestPaths"
+              ];
+            };
+            test-khanaa-dontUseUnittestDiscover-enabledTestPaths-unmatched-glob = testers.testBuildFailure' {
+              drv = test-khanaa-dontUseUnittestDiscover-enabledTestPaths.overrideAttrs {
+                pname = "test-unittestCheckHook-khanaa-dontUseUnittestDiscover-enabledTestPaths-unmatched-glob";
+                enabledTestPaths = [
+                  "tests/test_*.py"
+                  # This matches no paths.
+                  "tests/*_test.py"
+                ];
+              };
+              expectedBuilderLogEntries = [
+                "matches no paths"
+              ];
+            };
+            test-khanaa-unittestStartDir = test-khanaa.overrideAttrs {
+              pname = "test-unittestCheckHook-khanaa-unittestStartDir";
+              unittestStartDir = "tests";
+            };
+            test-khanaa-unittestFilePattern = test-khanaa.overrideAttrs {
+              pname = "test-unittestCheckHook-khanaa-unittestFilePattern";
+              unittestFilePattern = "test_*n.py";
+            };
+            test-khanaa-enabledTests = test-khanaa.overrideAttrs {
+              pname = "test-unittestCheckHook-enabledTests";
+              enabledTests = [
+                "test_general"
+                "test_setting_form"
+              ];
+            };
+          };
+      };
     } ./unittest-check-hook.sh
   ) { };
 
