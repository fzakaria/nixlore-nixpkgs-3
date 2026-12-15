From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mistral-vibe: 3.2.2 -> 3.2.3
Date: Tue, 15 Dec 2026 02:21:04 +0000
Message-ID: <602610.patch.26c6a9d99274@nixpkgs.nixlore.dev>
In-Reply-To: <602610@nixpkgs.nixlore.dev>
References: <602610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602610/commits/26c6a9d992748812938b8c596ccedf674b2d71c7
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mistral-vibe/package.nix | 14 ++++++++++++--
 pkgs/by-name/mi/mistral-vibe/vibe-rs.nix |  2 +-
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 05231edf9fc5..8160429f29b9 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "3.2.2";
+  version = "3.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GQWnuzgEtdEdzGSpnZteVR+63TtqzeEYU5dBrKxcFqg=";
+    hash = "sha256-IMzugOeCKewAuCEwj8uM+N5l5L5StLd/LrwcdOkU4HI=";
   };
 
   patches = [
@@ -37,6 +37,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
         --replace-fail \
           'Path(sys.executable).with_name(' \
           "Path('$out/bin/vibe').with_name("
+    ''
+    # The MCP client sanitizes the server environment, dropping the Nix test dependencies.
+    + ''
+      substituteInPlace tests/tools/test_mcp.py \
+        --replace-fail \
+          'build_stdio_params([sys.executable, str(script)])' \
+          'build_stdio_params([sys.executable, str(script)], env={"PYTHONPATH": ":".join(sys.path)})'
     '';
 
   # The Unified Harness native extension (`mistralai_vibe_local_harness._native`)
@@ -218,6 +225,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # TypeError: OTLPSpanExporter.__init__() got an unexpected keyword argument '_transport'
     # (requires opentelemetry-exporter-otlp-proto-http>=1.45.0)
     "test_trace_export_swaps_each_batch_and_keeps_tenant_headers"
+
+    # Both Sentry's asyncio integration and the ACP handler capture the same exception.
+    "test_acp_session_counts_a_failed_request"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # The killed shell's stdout does not close in time (TimeoutError)
diff --git a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
index a2b4db00887c..6b845bc545e7 100644
--- a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
+++ b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/vibe/cli-rust";
 
-  cargoHash = "sha256-RDXhp7Mgg6YT2OlPzLSqW0AhjM/JMqZRwvFqKwePG08=";
+  cargoHash = "sha256-tqs7ko+60Q5/hhlR75y3VMW95CzaT1o3swkF1Vz4oEM=";
 
   nativeBuildInputs = [
     pkg-config
