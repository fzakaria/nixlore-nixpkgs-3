From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] python3Packages.mcp-types: mark broken when using mcp_1
Date: Wed, 30 Sep 2026 16:36:39 +0000
Message-ID: <568727.patch.7b189cfc00d1@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/7b189cfc00d1feeda043fac3434ea33428700d1d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163639.eWuJQX80d8X3CXbCs2mTaGevZAZ8vPzWlB99IbsCAVg@z>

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
