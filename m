From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] python3Packages.pydantic-ai-slim: add fastmcp-tasks to the mcp-tasks extra
Date: Tue, 15 Sep 2026 07:15:01 +0000
Message-ID: <563493.patch.6e928e97b2de@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/6e928e97b2de377ae90197b6ce0540a0210d74c9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915071501.iJ61mF1MdanCHaPTo2W4RBXDLY064jUqtalvfuRQVYk@z>

Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/development/python-modules/pydantic-ai-slim/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydantic-ai-slim/default.nix b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
index f4762de1489b..1f51a102bd23 100644
--- a/pkgs/development/python-modules/pydantic-ai-slim/default.nix
+++ b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
@@ -29,6 +29,7 @@
   ddgs,
   exa-py,
   fastmcp-slim,
+  fastmcp-tasks,
   google-genai,
   groq,
   huggingface-hub,
@@ -130,8 +131,8 @@ buildPythonPackage (finalAttrs: {
     ++ logfire.optional-dependencies.httpx;
     mcp = [ fastmcp-slim ] ++ fastmcp-slim.optional-dependencies.client;
     mcp-tasks = [
-      # fastmcp-tasks is not packaged yet (requires FastMCP 4)
       fastmcp-slim
+      fastmcp-tasks
     ]
     ++ fastmcp-slim.optional-dependencies.client;
     mistral = [ mistralai ];
