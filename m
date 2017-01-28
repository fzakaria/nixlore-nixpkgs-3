From: "Michael Peyton Jones" <michaelpj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arbtt: multi-user.target does not exist in user systemd
Date: Sat, 28 Jan 2017 14:35:00 +0000
Message-ID: <22230.patch.46c0da181832@nixpkgs.nixlore.dev>
In-Reply-To: <22230@nixpkgs.nixlore.dev>
References: <22230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22230/commits/46c0da181832d0981aece95303438ff61f000917
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/arbtt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/arbtt.nix b/nixos/modules/services/monitoring/arbtt.nix
index 27d59e367d5c..1135c2c441cb 100644
--- a/nixos/modules/services/monitoring/arbtt.nix
+++ b/nixos/modules/services/monitoring/arbtt.nix
@@ -49,7 +49,7 @@ in {
   config = mkIf cfg.enable {
     systemd.user.services.arbtt = {
       description = "arbtt statistics capture service";
-      wantedBy = [ "multi-user.target" ];
+      wantedBy = [ "default.target" ];
 
       serviceConfig = {
         Type = "simple";
