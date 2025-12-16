From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] nixos/sogo: remove superflouous allow in nginx virtualhosts
Date: Tue, 16 Dec 2025 21:41:44 +0000
Message-ID: <471466.patch.fb539bcdb6f2@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/fb539bcdb6f2cdbb66ea4225479a52127d9e56ba
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/sogo.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/sogo.nix b/nixos/modules/services/web-apps/sogo.nix
index e268e3ec4a3b..c1e634d847c3 100644
--- a/nixos/modules/services/web-apps/sogo.nix
+++ b/nixos/modules/services/web-apps/sogo.nix
@@ -237,13 +237,11 @@ in
     services.nginx.virtualHosts."${cfg.vhostName}" = {
       locations."/".extraConfig = ''
         rewrite ^ https://$server_name/SOGo;
-        allow all;
       '';
 
       # For iOS 7
       locations."/principals/".extraConfig = ''
         rewrite ^ https://$server_name/SOGo/dav;
-        allow all;
       '';
 
       locations."^~/SOGo".extraConfig = ''
@@ -272,12 +270,10 @@ in
 
       locations."/SOGo.woa/WebServerResources/".extraConfig = ''
         alias ${pkgs.sogo}/lib/GNUstep/SOGo/WebServerResources/;
-        allow all;
       '';
 
       locations."/SOGo/WebServerResources/".extraConfig = ''
         alias ${pkgs.sogo}/lib/GNUstep/SOGo/WebServerResources/;
-        allow all;
       '';
 
       locations."~ ^/SOGo/so/ControlPanel/Products/([^/]*)/Resources/(.*)$".extraConfig = ''
