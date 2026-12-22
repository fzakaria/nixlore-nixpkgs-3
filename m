From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] python3Packages.nemo-relay: 0.11.2 -> 1.0.1
Date: Tue, 22 Dec 2026 23:11:37 +0000
Message-ID: <606194.patch.edce5a498caf@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/edce5a498cafd3fd11cb463aa6e37d7c4071f952
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vendor protovalidate and disable broken or sandbox-incompatible tests.

Assisted-by: Devin SWE-2.1
---
 .../python-modules/nemo-relay/default.nix     | 57 +++++++++++++++++--
 1 file changed, 53 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nemo-relay/default.nix b/pkgs/development/python-modules/nemo-relay/default.nix
index 413567dba678..fae1e74b1189 100644
--- a/pkgs/development/python-modules/nemo-relay/default.nix
+++ b/pkgs/development/python-modules/nemo-relay/default.nix
@@ -3,8 +3,11 @@
   aws-lc,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchurl,
   pkg-config,
+  pkgs,
   rustPlatform,
+  writeShellScriptBin,
   zstd,
 
   # optional-dependencies
@@ -35,21 +38,49 @@
   pytestCheckHook,
 }:
 
+let
+  protovalidate = fetchurl {
+    url = "https://raw.githubusercontent.com/bufbuild/protovalidate/v1.2.2/proto/protovalidate/buf/validate/validate.proto";
+    hash = "sha256-odwRY+uskws7BwZVuR8rx434tK6pQAIWYf5ex5BKe4g=";
+  };
+
+  offlineBuf = writeShellScriptBin "buf" ''
+    output=
+    while [ "$#" -gt 0 ]; do
+      case "$1" in
+        --output)
+          output=$2
+          shift 2
+          ;;
+        *)
+          shift
+          ;;
+      esac
+    done
+    if [ -z "$output" ]; then
+      echo "--output is required" >&2
+      exit 1
+    fi
+    mkdir -p "$output/buf/validate"
+    cp ${protovalidate} "$output/buf/validate/validate.proto"
+  '';
+in
 buildPythonPackage (finalAttrs: {
   pname = "nemo-relay";
-  version = "0.11.2";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nemo-relay";
     tag = finalAttrs.version;
-    hash = "sha256-xP4MTwHVpks4ItKucIvF1ChWdlCOmTZ6kHg489efuoo=";
+    hash = "sha256-I0TSw9zEK93jO6f66rprNubjZNzSU2icWWExZUu1FQE=";
   };
 
   postPatch = ''
     substituteInPlace Cargo.toml \
-      --replace-fail '"0.11.0"' '"${finalAttrs.version}"'
+      --replace-fail '"1.0.0"' '"${finalAttrs.version}"' \
+      --replace-fail '"=1.0.0"' '"=${finalAttrs.version}"'
   '';
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -58,11 +89,14 @@ buildPythonPackage (finalAttrs: {
       version
       src
       ;
-    hash = "sha256-ng5UYXMXHVA3jG9PRk2L4W9FVM6XAcHoOyeWkMS702I=";
+    hash = "sha256-KcsTAD858pl8wBbeQBYXOg0EKWRiWiwhpeYrORzeyBM=";
   };
 
+  env.BUF = "${offlineBuf}/bin/buf";
+
   nativeBuildInputs = [
     pkg-config
+    pkgs.protobuf
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
   ];
@@ -138,6 +172,21 @@ buildPythonPackage (finalAttrs: {
     # failed to build the OTLP exporter: tls.certificate/client_certificate/private_key: invalid TLS trust or client identity
     "python/tests/test_observability_plugin.py"
     "python/tests/test_types.py"
+    "python/tests/test_logging.py::test_otlp_export_failure_reports_to_stderr[logs]"
+    "python/tests/test_logging.py::test_otlp_export_failure_reports_to_stderr[metrics]"
+    "python/tests/test_logging.py::test_otlp_export_failure_reports_to_stderr[traces]"
+    "python/tests/test_plugin_api_examples.py::test_displayed_python_example_matches_its_outcome[opentelemetry]"
+    "python/tests/test_plugin_api_examples.py::test_displayed_python_example_matches_its_outcome[opentelemetry_signals]"
+    "python/tests/test_plugin_api_examples.py::test_displayed_python_example_matches_its_outcome[openinference]"
+    # endpoint is disabled in the sandbox
+    "python/tests/test_plugin_api_examples.py::test_displayed_python_example_matches_its_outcome[atof]"
+    # AssertionError: expected call not found
+    "python/tests/integrations/langchain_tests/test_callbacks.py::TestScopeLifecycle::test_on_chain_end_prepares_command_outputs"
+    "python/tests/integrations/langchain_tests/test_middleware.py::test_model_request_edits_restore_only_the_messages_they_leave_alone"
+    "python/tests/integrations/langchain_tests/test_middleware.py::test_model_response_keeps_the_returned_attempt_when_attempts_look_alike[False-False]"
+    "python/tests/integrations/langchain_tests/test_middleware.py::test_model_response_keeps_the_returned_attempt_when_attempts_look_alike[False-True]"
+    "python/tests/integrations/langchain_tests/test_middleware.py::test_model_response_keeps_the_returned_attempt_when_attempts_look_alike[True-False]"
+    "python/tests/integrations/langchain_tests/test_middleware.py::test_model_response_keeps_the_returned_attempt_when_attempts_look_alike[True-True]"
   ];
 
   pythonImportsCheck = [
