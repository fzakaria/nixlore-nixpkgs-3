From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mistral-vibe: fix package checks
Date: Tue, 15 Dec 2026 02:21:06 +0000
Message-ID: <602610.patch.d4dc91ba6d6a@nixpkgs.nixlore.dev>
In-Reply-To: <602610@nixpkgs.nixlore.dev>
References: <602610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602610/commits/d4dc91ba6d6aa196c5a8e807e37fa926e2325223
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215022106.jMKSEC1ybtpbj-EFoPp626v0bSwiVOIv_fKgLctQ8ZE@z>

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 25 ++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 76421f09982d..099ff92bdfdc 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -30,14 +30,19 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ./tolerate-unavailable-nice.patch
   ];
 
-  postPatch =
+  postPatch = ''
     # The e2e tests expect the `vibe` executables to sit next to the Python interpreter
-    ''
-      substituteInPlace tests/e2e/common.py \
-        --replace-fail \
-          'Path(sys.executable).with_name(' \
-          "Path('$out/bin/vibe').with_name("
-    '';
+    substituteInPlace tests/e2e/common.py \
+      --replace-fail \
+        'Path(sys.executable).with_name(' \
+        "Path('$out/bin/vibe').with_name("
+
+    # The MCP client sanitizes the server environment, dropping the Nix test dependencies.
+    substituteInPlace tests/tools/test_mcp.py \
+      --replace-fail \
+        'build_stdio_params([sys.executable, str(script)])' \
+        'build_stdio_params([sys.executable, str(script)], env={"PYTHONPATH": ":".join(sys.path)})'
+  '';
 
   # The Unified Harness native extension (`mistralai_vibe_local_harness._native`)
   cargoRoot = "harness/core";
@@ -218,11 +223,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # TypeError: OTLPSpanExporter.__init__() got an unexpected keyword argument '_transport'
     # (requires opentelemetry-exporter-otlp-proto-http>=1.45.0)
     "test_trace_export_swaps_each_batch_and_keeps_tenant_headers"
+
+    # Both Sentry's asyncio integration and the ACP handler capture the same exception.
+    "test_acp_session_counts_a_failed_request"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # The stdio MCP server closes before the client receives the initialization response.
-    "test_a_stdio_server_is_told_vibe_is_the_client"
-
     # The killed shell's stdout does not close in time (TimeoutError)
     "test_killing_a_shell_right_after_its_first_output_kills_its_next_command"
 
