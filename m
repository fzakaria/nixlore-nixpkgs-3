From: "Lengyel Balazs" <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.nextcloud: add port option
Date: Fri, 05 Oct 2018 14:57:54 +0000
Message-ID: <47919.patch.539bd49991c3@nixpkgs.nixlore.dev>
In-Reply-To: <47919@nixpkgs.nixlore.dev>
References: <47919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47919/commits/539bd49991c34f54c1a1c072dfd88c708bc9beb3
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 44c3df1d057b..63a2212e39f6 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -71,6 +71,13 @@ in {
     };
 
     nginx.enable = mkEnableOption "nginx vhost management";
+    nginx.port = mkOption {
+      type = types.nullOr types.int;
+      default = null;
+      description = ''
+        Port for nginx to listen on.
+      '';
+    };
 
     webfinger = mkOption {
       type = types.bool;
@@ -365,6 +372,7 @@ in {
         enable = true;
         virtualHosts = {
           "${cfg.hostName}" = {
+            listen = if cfg.nginx.port != null then [ { addr = "*"; port = cfg.nginx.port; } ] else [];
             root = pkgs.nextcloud;
             locations = {
               "= /robots.txt" = {
