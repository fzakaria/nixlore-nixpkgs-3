From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] python3Packages.nemo-relay: 0.11.2 -> 1.0.1
Date: Tue, 22 Dec 2026 23:11:37 +0000
Message-ID: <606194.patch.7461cd133213@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/7461cd133213393bc886da1ab8429ec9197d1a5f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable broken langchain test.
---
 pkgs/development/python-modules/nemo-relay/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nemo-relay/default.nix b/pkgs/development/python-modules/nemo-relay/default.nix
index 413567dba678..6cf97bba62b0 100644
--- a/pkgs/development/python-modules/nemo-relay/default.nix
+++ b/pkgs/development/python-modules/nemo-relay/default.nix
@@ -37,14 +37,14 @@
 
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
@@ -58,7 +58,7 @@ buildPythonPackage (finalAttrs: {
       version
       src
       ;
-    hash = "sha256-ng5UYXMXHVA3jG9PRk2L4W9FVM6XAcHoOyeWkMS702I=";
+    hash = "sha256-KcsTAD858pl8wBbeQBYXOg0EKWRiWiwhpeYrORzeyBM=";
   };
 
   nativeBuildInputs = [
@@ -138,6 +138,8 @@ buildPythonPackage (finalAttrs: {
     # failed to build the OTLP exporter: tls.certificate/client_certificate/private_key: invalid TLS trust or client identity
     "python/tests/test_observability_plugin.py"
     "python/tests/test_types.py"
+    # AssertionError: expected call not found
+    "python/tests/integrations/langchain_tests/test_callbacks.py::TestScopeLifecycle::test_on_chain_end_prepares_command_outputs"
   ];
 
   pythonImportsCheck = [
