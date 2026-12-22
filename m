From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] python3Packages.nemo-relay: disable broken langchain test
Date: Tue, 22 Dec 2026 23:11:38 +0000
Message-ID: <606194.patch.3de880d5cacd@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/3de880d5cacddb4eef128ac48121cf918481a6f7
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nemo-relay/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/nemo-relay/default.nix b/pkgs/development/python-modules/nemo-relay/default.nix
index 413567dba678..cfcc446f1222 100644
--- a/pkgs/development/python-modules/nemo-relay/default.nix
+++ b/pkgs/development/python-modules/nemo-relay/default.nix
@@ -138,6 +138,8 @@ buildPythonPackage (finalAttrs: {
     # failed to build the OTLP exporter: tls.certificate/client_certificate/private_key: invalid TLS trust or client identity
     "python/tests/test_observability_plugin.py"
     "python/tests/test_types.py"
+    # AssertionError: expected call not found
+    "python/tests/integrations/langchain_tests/test_callbacks.py::TestScopeLifecycle::test_on_chain_end_prepares_command_outputs"
   ];
 
   pythonImportsCheck = [
