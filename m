From: "Victor SENE" <victor@sene.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud : added options to customize the listening address/port
Date: Thu, 04 Oct 2018 14:56:20 +0000
Message-ID: <47868.patch.c5b5826cbf38@nixpkgs.nixlore.dev>
In-Reply-To: <47868@nixpkgs.nixlore.dev>
References: <47868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47868/commits/c5b5826cbf38f005d68496f75092151cc9731cb5
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 44c3df1d057b..81da5fc6a2eb 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -70,7 +70,19 @@ in {
       '';
     };
 
-    nginx.enable = mkEnableOption "nginx vhost management";
+    nginx = {
+      enable = mkEnableOption "nginx vhost management";
+      addr = mkOption {
+        type = types.str;
+        default = "[::]";
+        description = "Address listened to by nginx service";
+      };
+      port = mkOption {
+        type = types.int;
+        default = 80;
+        description = "Port listened to by nginx service";
+      };
+    };
 
     webfinger = mkOption {
       type = types.bool;
@@ -366,6 +378,7 @@ in {
         virtualHosts = {
           "${cfg.hostName}" = {
             root = pkgs.nextcloud;
+            listen = [ { addr = "${cfg.nginx.addr}"; port = cfg.nginx.port; } ];
             locations = {
               "= /robots.txt" = {
                 priority = 100;
