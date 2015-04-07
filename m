From: "Oliver Matthews" <oliver@codersoffortune.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Dont' open firewall by default
Date: Tue, 07 Apr 2015 12:06:53 +0000
Message-ID: <7236.patch.34b056030dc1@nixpkgs.nixlore.dev>
In-Reply-To: <7236@nixpkgs.nixlore.dev>
References: <7236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7236/commits/34b056030dc1f255c4eee36ab9dc1853d2863c31
X-GitHub-Login: cwoac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/minecraft-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
index cfa15f796319..d2c8af6de0c5 100644
--- a/nixos/modules/services/games/minecraft-server.nix
+++ b/nixos/modules/services/games/minecraft-server.nix
@@ -30,7 +30,7 @@ in
 
       openFirewall = mkOption {
         type = types.bool;
-        default = true;
+        default = false;
         description = ''
           Whether to open ports in the firewall (if enabled) for the server.
         '';
