From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] NixOS Manual: Do not use unfree packages as default value.
Date: Wed, 08 Apr 2015 21:17:43 +0000
Message-ID: <7278.patch.3eef61a6eb4f@nixpkgs.nixlore.dev>
In-Reply-To: <7278@nixpkgs.nixlore.dev>
References: <7278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7278/commits/3eef61a6eb4f1f53491c94dfcb0413ef3d71c129
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/btsync.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/btsync.nix b/nixos/modules/services/networking/btsync.nix
index 0bfd3b74348f..8b90f295ed46 100644
--- a/nixos/modules/services/networking/btsync.nix
+++ b/nixos/modules/services/networking/btsync.nix
@@ -200,7 +200,6 @@ in
 
       package = mkOption {
         type = types.package;
-        default = pkgs.bittorrentSync14;
         example = literalExample "pkgs.bittorrentSync20";
         description = ''
           Branch of bittorrent sync to use.
@@ -277,6 +276,8 @@ in
         }
       ];
 
+    services.btsync.package = mkOptionDefault pkgs.bittorrentSync14;
+
     users.extraUsers.btsync = {
       description     = "Bittorrent Sync Service user";
       home            = cfg.storagePath;
