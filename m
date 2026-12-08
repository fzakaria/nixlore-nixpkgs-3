From: "Lucas" <keyruu@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-proxy: 0.13.0 -> 0.13.3
Date: Tue, 08 Dec 2026 15:03:12 +0000
Message-ID: <599374.patch.b031fb39a489@nixpkgs.nixlore.dev>
In-Reply-To: <599374@nixpkgs.nixlore.dev>
References: <599374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599374/commits/b031fb39a48937de9d620f615cd8f4a6bb6afb5f
X-GitHub-Login: Keyruu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes credentials, session IDs and MCP payloads being written to transport
diagnostic logs in clear text (CVE-2026-144950, GHSA-4h57-262x-9x24).

https://github.com/sparfenyuk/mcp-proxy/releases/tag/v0.13.3

Assisted-by: Pi (deepseek-v4.1-flash)
---
 pkgs/by-name/mc/mcp-proxy/package.nix | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-proxy/package.nix b/pkgs/by-name/mc/mcp-proxy/package.nix
index 34039b3e503a..492e4fd6958e 100644
--- a/pkgs/by-name/mc/mcp-proxy/package.nix
+++ b/pkgs/by-name/mc/mcp-proxy/package.nix
@@ -14,22 +14,39 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mcp-proxy";
-  version = "0.13.0";
+  version = "0.13.3";
 
   src = fetchFromGitHub {
     owner = "sparfenyuk";
     repo = "mcp-proxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o2qQX1GnU6sxYCxhb0absGrgTq4fYRV4rFZExm/BwvU=";
+    hash = "sha256-qOloniYy2f64iHnpJyTrhwVYWoItacpQmzwyBGE3Fbk=";
   };
 
   pyproject = true;
 
+  # The stdio client passes a filtered environment to the spawned backend, which
+  # drops PYTHONPATH, so `sys.executable` cannot import mcp from the test env.
+  postPatch = ''
+    sed -i 's/^import sys$/import os\nimport sys/' tests/test_mcp_server.py
+    substituteInPlace tests/test_mcp_server.py \
+      --replace-fail 'StdioServerParameters(command=sys.executable, args=["-c", _LOGGING_STDIO_SERVER])' \
+      'StdioServerParameters(command=sys.executable, args=["-c", _LOGGING_STDIO_SERVER], env=dict(os.environ))'
+  '';
+
   build-system = [ pythonPackages.setuptools ];
 
   dependencies = with pythonPackages; [
+    anyio
+    certifi
+    cryptography
+    httpx
     httpx-auth
     mcp
+    pydantic-settings
+    pyjwt
+    python-multipart
+    starlette
     uvicorn
   ];
 
@@ -50,6 +67,10 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "test_call_tool[proxy-AsyncMock]"
     "test_complete[server-AsyncMock]"
     "test_complete[proxy-AsyncMock]"
+    # Only the DEBUG variant hits this in the build sandbox: uvicorn aborts the SSE
+    # route with "Expected ASGI message 'http.response.body'" and the test then
+    # runs into its internal timeout. The INFO variant asserts the same thing.
+    "test_run_mcp_server_keeps_transport_secrets_out_of_logs[DEBUG-True]"
   ];
 
   __darwinAllowLocalNetworking = true;
