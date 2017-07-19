From: "Michael Peyton Jones" <michaelpj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Factorio service: fix typo in attribute path
Date: Wed, 19 Jul 2017 21:15:56 +0000
Message-ID: <27509.patch.53be18cf23e8@nixpkgs.nixlore.dev>
In-Reply-To: <27509@nixpkgs.nixlore.dev>
References: <27509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27509/commits/53be18cf23e81f73876f07eaea113b0ead22e3f5
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/factorio.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
index e7f070d08773..1dc8ce93a0e5 100644
--- a/nixos/modules/services/games/factorio.nix
+++ b/nixos/modules/services/games/factorio.nix
@@ -39,7 +39,7 @@ let
     admins = [];
   };
   serverSettingsFile = pkgs.writeText "server-settings.json" (builtins.toJSON (filterAttrsRecursive (n: v: v != null) serverSettings));
-  modDir = pkgs.factorio-mkModDirDrv cfg.mods;
+  modDir = pkgs.factorio-utils.mkModDirDrv cfg.mods;
 in
 {
   options = {
