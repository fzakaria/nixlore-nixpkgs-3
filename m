From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nextcloud: incorporate improvements from #44839
Date: Mon, 13 Aug 2018 20:30:50 +0000
Message-ID: <44994.patch.9bdd7afc28c8@nixpkgs.nixlore.dev>
In-Reply-To: <44994@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994/commits/9bdd7afc28c81ba9f7d56b5c0b7621bedc92b587
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #44839

Co-authored-by: Janne Heß <janne@hess.ooo>
---
 nixos/modules/services/web-apps/nextcloud.nix | 49 ++++++++++++++++++-
 1 file changed, 47 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 0284756b9e70..cc68ead4433e 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -6,7 +6,9 @@ let
   cfg = config.services.nextcloud;
 
   phpOptionsExtensions = ''
-    extension = ${pkgs.php71Packages.apcu}/lib/php/extensions/apcu.so
+    ${optionalString cfg.caching.apcu "extension=${pkgs.php71Packages.apcu}/lib/php/extensions/apcu.so"}
+    ${optionalString cfg.caching.redis "extension=${pkgs.php71Packages.redis}/lib/php/extensions/redis.so"}
+    ${optionalString cfg.caching.memcached "extension=${pkgs.php71Packages.memcached}/lib/php/extensions/memcached.so"}
     zend_extension = opcache.so
     opcache.enable = 1
   '';
@@ -66,6 +68,15 @@ in {
 
     nginx.enable = mkEnableOption "nginx vhost management";
 
+    webfinger = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enable this option if you plan on using the webfinger plugin.
+        The appropriate nginx rewrite rules will be added to your configuration.
+      '';
+    };
+
     phpOptions = mkOption {
       type = types.attrsOf types.str;
       default = {
@@ -130,6 +141,34 @@ in {
         description = "Admin Password";
       };
     };
+
+    caching = {
+      apcu = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to load the APCu module into PHP.
+        '';
+      };
+      redis = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to load the Redis module into PHP.
+          You still need to enable Redis in your config.php.
+          See https://docs.nextcloud.com/server/13/admin_manual/configuration_server/caching_configuration.html
+        '';
+      };
+      memcached = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to load the Memcached module into PHP.
+          You still need to enable Memcached in your config.php.
+          See https://docs.nextcloud.com/server/13/admin_manual/configuration_server/caching_configuration.html
+        '';
+      };
+    };
   };
 
   config = mkIf cfg.enable (mkMerge [
@@ -152,7 +191,8 @@ in {
               ],
               'datadirectory' => '${cfg.home}/data',
               'skeletondirectory' => '${cfg.skeletonDirectory}',
-              'memcache.local' => '\OC\Memcache\APCu',
+              ${optionalString cfg.caching.apcu "'memcache.local' => '\\OC\\Memcache\\APCu',"}
+              'log_type' => 'syslog',
             ];
           '';
           autoConfig = pkgs.writeText "nextcloud-autoconfig.php" (let acfg = cfg.autoconfig; in ''
@@ -317,6 +357,11 @@ in {
               gzip_min_length 256;
               gzip_proxied expired no-cache no-store private no_last_modified no_etag auth;
               gzip_types application/atom+xml application/javascript application/json application/ld+json application/manifest+json application/rss+xml application/vnd.geo+json application/vnd.ms-fontobject application/x-font-ttf application/x-web-app-manifest+json application/xhtml+xml application/xml font/opentype image/bmp image/svg+xml image/x-icon text/cache-manifest text/css text/plain text/vcard text/vnd.rim.location.xloc text/vtt text/x-component text/x-cross-domain-policy;
+
+              ${optionalString cfg.webfinger ''
+                rewrite ^/.well-known/host-meta /public.php?service=host-meta last;
+                rewrite ^/.well-known/host-meta.json /public.php?service=host-meta-json last;
+              ''}
             '';
           };
         };
