From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mistral-vibe: 3.2.3 -> 3.2.7
Date: Tue, 15 Dec 2026 02:21:08 +0000
Message-ID: <602610.patch.6207a835a197@nixpkgs.nixlore.dev>
In-Reply-To: <602610@nixpkgs.nixlore.dev>
References: <602610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602610/commits/6207a835a197bc293b330c3c0307f81cd5563ad2
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 14 ++++++++------
 pkgs/by-name/mi/mistral-vibe/vibe-rs.nix |  2 +-
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 2070ef562df1..10f8a26f544f 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "3.2.3";
+  version = "3.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IMzugOeCKewAuCEwj8uM+N5l5L5StLd/LrwcdOkU4HI=";
+    hash = "sha256-rraFrAqBwbtKldgseTV3F/VSdCgjoGI8NeGIPeqNYhU=";
   };
 
   patches = [
@@ -49,7 +49,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     sourceRoot = "${finalAttrs.src.name}/${finalAttrs.cargoRoot}";
-    hash = "sha256-pE6+SVwQRCcanW3gmPYaHtx/CVXggglNuAIE+ZlPTwc=";
+    hash = "sha256-4IjDxmUgBApVgNxYFnYmlKGPWcBqYkn60rkzIH+NWi0=";
   };
 
   nativeBuildInputs = [
@@ -81,9 +81,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "opentelemetry-exporter-otlp-common"
     # Not packaged in nixpkgs, and not imported by vibe
     "mistralai-otel-observability"
-    # Not packaged in nixpkgs. Provides the `mistralai.vibe.harness` target runtime,
-    # which vibe itself does not import (only tests/app_server/test_session_api_rename.py)
-    "mistralai-vibe-harness"
   ];
   dependencies =
     with python3Packages;
@@ -131,6 +128,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       mcp-types
       miniaudio
       mistralai
+      mistralai-vibe-harness
       more-itertools
       opentelemetry-api
       opentelemetry-exporter-http-transport
@@ -226,6 +224,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
     # Both Sentry's asyncio integration and the ACP handler capture the same exception.
     "test_acp_session_counts_a_failed_request"
+
+    # Python 3.14's Path.resolve() no longer raises on symlink loops
+    "test_file_effect_inside_a_symlink_loop_has_no_location"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # The killed shell's stdout does not close in time (TimeoutError)
@@ -254,6 +255,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "tests/e2e/test_cli_tui_onboarding.py"
     "tests/e2e/test_cli_tui_session_exit.py"
     "tests/e2e/test_cli_tui_streaming.py"
+    "tests/e2e/test_cli_tui_target_bash_interrupt.py"
     "tests/e2e/test_cli_tui_tool_approval.py"
 
     # ACP tests require network access
diff --git a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
index 6b845bc545e7..bd22c2fbadf5 100644
--- a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
+++ b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/vibe/cli-rust";
 
-  cargoHash = "sha256-tqs7ko+60Q5/hhlR75y3VMW95CzaT1o3swkF1Vz4oEM=";
+  cargoHash = "sha256-pfmkeQnKLT1oNUpX3vuro0Q8ONPMzFVS5FNspbnl7V8=";
 
   nativeBuildInputs = [
     pkg-config
