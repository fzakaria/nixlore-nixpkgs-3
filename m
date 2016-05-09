From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] clean up nginx role to put custom config into /etc/local and provide gentoo bw compat with symlinks
Date: Mon, 09 May 2016 09:37:17 +0000
Message-ID: <15317.patch.ef7d2bc5d776@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/ef7d2bc5d77661a2cc1f0f8916bd983d7d77b62e
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/roles/nginx.nix | 28 +++++++++-------------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/flyingcircus/roles/nginx.nix b/nixos/modules/flyingcircus/roles/nginx.nix
index 0a8d1331f04e..c0344ea3e2f7 100644
--- a/nixos/modules/flyingcircus/roles/nginx.nix
+++ b/nixos/modules/flyingcircus/roles/nginx.nix
@@ -3,8 +3,8 @@
 let
     cfg = config.flyingcircus;
 
-    localConfig = if pathExists /etc/nginx/local
-                  then "include ${/etc/nginx/local}/*.conf;"
+    localConfig = if pathExists /etc/local/nginx
+                  then "include ${/etc/local/nginx}/*.conf;"
                   else "";
 
     baseConfig =
@@ -127,22 +127,11 @@ in
 
         system.activationScripts.nginx = ''
             install -d -o ${toString config.ids.uids.nginx} /var/log/nginx
+            install -d -o ${toString config.ids.uids.nginx} /etc/local/nginx
         '';
 
-        jobs.fcio-stubs-nginx = mkIf config.flyingcircus.compat.gentoo.enable {
-            description = "Create FC IO stubs for nginx";
-            task = true;
-            startOn = "started networking";
-            script = ''
-              install -d -o vagrant /etc/nginx/local
-            '';
-        };
-
-
-      environment.etc =
-        if cfg.compat.gentoo.enable
-        then {
-            "nginx/fastcgi_params".text = ''
+        environment.etc = {
+            "local/nginx/fastcgi_params".text = ''
                 fastcgi_param  QUERY_STRING       $query_string;
                 fastcgi_param  REQUEST_METHOD     $request_method;
                 fastcgi_param  CONTENT_TYPE       $content_type;
@@ -167,7 +156,12 @@ in
                 # PHP only, required if PHP was built with --enable-force-cgi-redirect
                 fastcgi_param  REDIRECT_STATUS    200;
               '';
+        } //
+        (if cfg.compat.gentoo.enable
+        then {
+            "nginx/local".source = /etc/local/nginx;
+            "nginx/fastcgi_params".source = /etc/local/nginx/fastcgi_params;
           }
-        else {};
+        else {});
     };
 }
