From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] module pgpkeyserver-lite: make hkpAddress a string type option
Date: Thu, 20 Jul 2017 07:50:45 +0000
Message-ID: <27515.patch.0fc10baad5b7@nixpkgs.nixlore.dev>
In-Reply-To: <27515@nixpkgs.nixlore.dev>
References: <27515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27515/commits/0fc10baad5b73b8f186b12d087ba35d4de9bcf97
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and use (builtins.head services.sks.hkpAddress) as default value
---
 nixos/modules/services/web-apps/pgpkeyserver-lite.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/pgpkeyserver-lite.nix b/nixos/modules/services/web-apps/pgpkeyserver-lite.nix
index 2d39a68dc57d..93f69bd12651 100644
--- a/nixos/modules/services/web-apps/pgpkeyserver-lite.nix
+++ b/nixos/modules/services/web-apps/pgpkeyserver-lite.nix
@@ -36,8 +36,8 @@ in
       };     
 
       hkpAddress = mkOption {
-        default = sksCfg.hkpAddress;
-        type = types.listOf types.str;
+        default = builtins.head sksCfg.hkpAddress;
+        type = types.str;
         description = "
           Wich ip address the sks-keyserver is listening on.
         ";
@@ -58,14 +58,13 @@ in
     services.nginx.enable = true;
 
     services.nginx.virtualHosts = let
-      hkpAddress = builtins.concatStringsSep " " cfg.hkpAddress;
       hkpPort = builtins.toString cfg.hkpPort;
     in {
       "${cfg.hostname}" = {
         root = webPkg;
         locations = {
           "/pks".extraConfig = ''
-            proxy_pass         http://${hkpAddress}:${hkpPort};
+            proxy_pass         http://${cfg.hkpAddress}:${hkpPort};
             proxy_pass_header  Server;
             add_header         Via "1.1 ${cfg.hostname}";
           '';
