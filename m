From: "Robin Stumm" <serverkorken@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] znapzend service: fix autostart
Date: Mon, 15 May 2017 13:34:11 +0000
Message-ID: <25802.patch.72e50645a362@nixpkgs.nixlore.dev>
In-Reply-To: <25802@nixpkgs.nixlore.dev>
References: <25802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25802/commits/72e50645a36264ab2ead636c6f547109879f78a2
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/znapzend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
index 35c0308c9dc8..a980ac1b3b03 100644
--- a/nixos/modules/services/backup/znapzend.nix
+++ b/nixos/modules/services/backup/znapzend.nix
@@ -18,6 +18,7 @@ in
     systemd.services = {
       "znapzend" = {
         description = "ZnapZend - ZFS Backup System";
+        wantedBy    = [ "zfs.target" ];
         after       = [ "zfs.target" ];
 
         path = with pkgs; [ zfs mbuffer openssh ];
@@ -28,6 +29,5 @@ in
         };
       };
     };
-
   };
 }
