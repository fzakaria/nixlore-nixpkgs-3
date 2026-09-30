From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] python3Packages.mcp-types: mark broken when using mcp_1
Date: Wed, 30 Sep 2026 16:36:40 +0000
Message-ID: <568727.patch.e02eb00fa90b@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/e02eb00fa90b564d74ad1f775e45d58c8c7f006a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcp-types/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mcp-types/default.nix b/pkgs/development/python-modules/mcp-types/default.nix
index 6e613d4ccfb1..697e6e38b19c 100644
--- a/pkgs/development/python-modules/mcp-types/default.nix
+++ b/pkgs/development/python-modules/mcp-types/default.nix
@@ -38,5 +38,6 @@ buildPythonPackage (finalAttrs: {
     description = "Model Context Protocol wire types";
     homepage = "https://github.com/modelcontextprotocol/python-sdk/tree/main/src/mcp-types";
     inherit (mcp.meta) changelog license maintainers;
+    broken = lib.versionOlder mcp.version "2";
   };
 })
