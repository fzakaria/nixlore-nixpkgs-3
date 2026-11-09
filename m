From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.pydantic-ai-slim: use logfire-sdk instead of logfire
Date: Mon, 09 Nov 2026 07:02:54 +0000
Message-ID: <585287.patch.b741f0598c7f@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287/commits/b741f0598c7f18acfa89762b4e59b24ee7b7c8e8
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 .../development/python-modules/pydantic-ai-slim/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-ai-slim/default.nix b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
index f4762de1489b..1317bf351f29 100644
--- a/pkgs/development/python-modules/pydantic-ai-slim/default.nix
+++ b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
@@ -34,7 +34,7 @@
   huggingface-hub,
   hf-xet,
   httpx,
-  logfire,
+  logfire-sdk,
   markdownify,
   mistralai,
   openai,
@@ -124,10 +124,10 @@ buildPythonPackage (finalAttrs: {
       hf-xet
     ];
     logfire = [
-      logfire
+      logfire-sdk
       opentelemetry-instrumentation-httpx
     ]
-    ++ logfire.optional-dependencies.httpx;
+    ++ logfire-sdk.optional-dependencies.httpx;
     mcp = [ fastmcp-slim ] ++ fastmcp-slim.optional-dependencies.client;
     mcp-tasks = [
       # fastmcp-tasks is not packaged yet (requires FastMCP 4)
