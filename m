From: "Camilo Vera" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] semgrep: 1.180.0 -> 1.190.0
Date: Fri, 18 Dec 2026 23:02:48 +0000
Message-ID: <604439.patch.0211adb11d8b@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/0211adb11d8b0940d8f7a154dc5bca13843e9411
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/semgrep/common.nix         | 16 ++++++++--------
 .../python-modules/semgrep/default.nix        | 19 +++++++++++++++++--
 2 files changed, 25 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/semgrep/common.nix b/pkgs/development/python-modules/semgrep/common.nix
index 54219e007efc..646515428958 100644
--- a/pkgs/development/python-modules/semgrep/common.nix
+++ b/pkgs/development/python-modules/semgrep/common.nix
@@ -1,13 +1,13 @@
 { lib }:
 
 rec {
-  version = "1.180.0";
+  version = "1.190.0";
 
-  srcHash = "sha256-IaXW9gExaYqu/SBF/7Xu1Djx2GniVb50ZEv/35lwUNw=";
+  srcHash = "sha256-1ya7bXxF4KJNAQ07TgBv5NTutXMt2OOsc7GZQVTTCSw=";
 
   # This tag is used to select the correct wheel from PyPI.
   # It is updated by the update.sh script.
-  pythonWheelTag = "cp310.cp311.cp312.cp313.cp314.py310.py311.py312.py313.py314";
+  pythonWheelTag = "cp310.cp311.cp312.cp313.cp314.cp315.py310.py311.py312.py313.py314.py315";
 
   # submodule dependencies
   # these are fetched so we:
@@ -17,8 +17,8 @@ rec {
     "cli/src/semgrep/semgrep_interfaces" = {
       owner = "semgrep";
       repo = "semgrep-interfaces";
-      rev = "9782c7582ed1ce8fb93fcf5fb54ebd31408bf61e";
-      hash = "sha256-qwUOcOyZBHfg21CZxFKp8edmMlz9tt+stD7ukrrbP9Y=";
+      rev = "a956b9db6e4d18a8a93be63fb825b9bea6bece71";
+      hash = "sha256-lmjRmFdkLMy0Ooj/cbV3MhwH6EZBifLSMSVxJLl0CQY=";
     };
   };
 
@@ -29,15 +29,15 @@ rec {
   core = {
     x86_64-linux = {
       platform = "manylinux_2_34_x86_64";
-      hash = "sha256-FtsuJwargUqXXu7CXev61Jq7qEa3xRPYjgQURxUvhEc=";
+      hash = "sha256-apO9Vbl5ybu5KXvDDW3yh+ON23f8QQLqAyRwdddRyts=";
     };
     aarch64-linux = {
       platform = "manylinux_2_34_aarch64";
-      hash = "sha256-y6BvZLEOXshqCzqXV8/f3zzmwrvbXph2KqKksKKW+Mo=";
+      hash = "sha256-rEIjSygtOVvuh5lRKx75bBt7M2oQh1uRW65Bqtnjagg=";
     };
     aarch64-darwin = {
       platform = "macosx_11_0_arm64";
-      hash = "sha256-nGEHDqp954WoMY4dAN5skVHvpmDMPljD4v/W9eYYCvc=";
+      hash = "sha256-ynN2w0lHYBCARP7VkCWi6pYln7TeFtD9H1hdSmG8aZk=";
     };
   };
 
diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
index bcfcc2fc761c..baca4fbe50fb 100644
--- a/pkgs/development/python-modules/semgrep/default.nix
+++ b/pkgs/development/python-modules/semgrep/default.nix
@@ -13,6 +13,7 @@
   # python runtime dependencies
   attrs,
   boltons,
+  certifi,
   click,
   click-option-group,
   colorama,
@@ -23,6 +24,7 @@
   mcp,
   opentelemetry-api,
   opentelemetry-exporter-otlp-proto-http,
+  opentelemetry-instrumentation-logging,
   opentelemetry-instrumentation-requests,
   opentelemetry-instrumentation-threading,
   opentelemetry-sdk,
@@ -33,6 +35,7 @@
   rich,
   ruamel-yaml,
   semantic-version,
+  structlog,
   tomli,
   tqdm,
   typing-extensions,
@@ -100,8 +103,8 @@ buildPythonPackage (finalAttrs: {
 
       substituteInPlace src/semgrep/console_scripts/entrypoint.py \
         --replace-fail \
-          'path = shutil.which(core)' \
-          'path = "${lib.getExe semgrep-core}" if not pro else shutil.which(core)'
+          'path = find_executable(core)' \
+          'path = "${lib.getExe semgrep-core}" if not pro else find_executable(core)'
     '';
 
   # tell cli/setup.py to not copy semgrep-core into the result
@@ -118,14 +121,19 @@ buildPythonPackage (finalAttrs: {
     "mcp"
     "opentelemetry-api"
     "opentelemetry-exporter-otlp-proto-http"
+    "opentelemetry-instrumentation-logging"
+    "opentelemetry-instrumentation-requests"
+    "opentelemetry-instrumentation-threading"
     "opentelemetry-sdk"
     "peewee"
     "pyjwt"
+    "tomli"
     "wcmatch"
   ];
   dependencies = [
     attrs
     boltons
+    certifi
     click
     click-option-group
     colorama
@@ -136,6 +144,7 @@ buildPythonPackage (finalAttrs: {
     mcp
     opentelemetry-api
     opentelemetry-exporter-otlp-proto-http
+    opentelemetry-instrumentation-logging
     opentelemetry-instrumentation-requests
     opentelemetry-instrumentation-threading
     opentelemetry-sdk
@@ -146,6 +155,7 @@ buildPythonPackage (finalAttrs: {
     rich
     ruamel-yaml
     semantic-version
+    structlog
     tomli
     tqdm
     typing-extensions
@@ -169,6 +179,8 @@ buildPythonPackage (finalAttrs: {
     types-freezegun
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   disabledTestPaths = [
     "tests/default/e2e"
     "tests/default/e2e-other"
@@ -177,6 +189,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
+    # we hardcode the path to semgrep-core
+    "test_executable_path_fallback_ignores_cwd"
+    "test_missing_core_on_intel_macos_explains_alternatives"
     # requires .git directory
     "clean_project_url"
     # doesn't start flaky plugin correctly
