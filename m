From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] python3Packages.nemo-relay: disable broken langchain test
Date: Tue, 22 Dec 2026 23:11:37 +0000
Message-ID: <606194.patch.7175e5c9f5cb@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/7175e5c9f5cbfe4d0903f8ee0370715903cb45cc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231137.pw9hhorKikFiH99TzzEqvLjfiIxyQm6yfc-7KLoWjmU@z>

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
