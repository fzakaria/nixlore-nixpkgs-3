From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nexus: fix typo in SystemCallArchitectures
Date: Mon, 28 Dec 2026 18:30:33 +0000
Message-ID: <608602.patch.bef14bef9a45@nixpkgs.nixlore.dev>
In-Reply-To: <608602@nixpkgs.nixlore.dev>
References: <608602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608602/commits/bef14bef9a45b66c02abf5ebdc15eb911156a400
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/web-apps/nexus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nexus.nix b/nixos/modules/services/web-apps/nexus.nix
index 7d4d7057df7b..b3a75c0d6305 100644
--- a/nixos/modules/services/web-apps/nexus.nix
+++ b/nixos/modules/services/web-apps/nexus.nix
@@ -169,7 +169,7 @@ in
         ReadWritePaths = [
           cfg.home
         ];
-        SystemCallArchitecture = "native";
+        SystemCallArchitectures = "native";
         CapabilityBoundingSet = [ "" ];
         SystemCallFilter = [
           "@system-service"
