From: "koenigmaximilian" <github@koenigmaximilian.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update parity.nix
Date: Sun, 02 Apr 2017 21:23:20 +0000
Message-ID: <24576.patch.a4286743a2af@nixpkgs.nixlore.dev>
In-Reply-To: <24576@nixpkgs.nixlore.dev>
References: <24576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24576/commits/a4286743a2afcb3c69eafbc3a9eafb567199fa41
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/blockchain/parity.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/blockchain/parity.nix b/nixos/modules/services/blockchain/parity.nix
index bc27372cbfd4..49bee3125291 100644
--- a/nixos/modules/services/blockchain/parity.nix
+++ b/nixos/modules/services/blockchain/parity.nix
@@ -22,25 +22,26 @@ in
     services.parity = {
 
       enable = mkOption {
-        type = types.bool;
         default = false;
         description = "Enable ${description}";
+        type = types.bool;
       };
 
       package = mkOption {
         default = pkgs.altcoins.parity;
+        description = "Package to use";
         type = types.package;
       };
 
       user = mkOption {
          default = "parity";
-         defaultText = "Parity daemon user"; 
+         description = "Parity daemon user"; 
          type = types.str;
       };
 
       group = mkOption {
          default = "parity";
-         defaultText = "Parity daemon group";
+         description = "Parity daemon group";
          type = types.str;
       };
 
@@ -84,7 +85,7 @@ in
         name = opts.user.default;
         uid = config.ids.uids.${opts.user.default};
         group = opts.group.default;
-        description = opts.user.defaultText;
+        description = opts.user.description;
         home = cfg.dataDir;
         createHome = true;
       });
