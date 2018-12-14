From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginx: write vhosts to individual file
Date: Fri, 14 Dec 2018 19:01:45 +0000
Message-ID: <52098.patch.6969ed600f64@nixpkgs.nixlore.dev>
In-Reply-To: <52098@nixpkgs.nixlore.dev>
References: <52098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52098/commits/6969ed600f64ba28e33c2d24ba98fea3900b3f1a
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/default.nix    | 40 ++++++++++---------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 328ab5817f95..52b31b278cca 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -599,24 +599,7 @@ in
 
           ${cfg.commonHttpConfig}
 
-          ${vhosts}
-
-          ${optionalString cfg.statusPage ''
-            server {
-              listen 80;
-              ${optionalString enableIPv6 "listen [::]:80;" }
-
-              server_name localhost;
-
-              location /nginx_status {
-                stub_status on;
-                access_log off;
-                allow 127.0.0.1;
-                ${optionalString enableIPv6 "allow ::1;"}
-                deny all;
-              }
-            }
-          ''}
+          include /etc/nginx/vhosts/*.conf
 
           ${cfg.appendHttpConfig}
         }''}
@@ -632,6 +615,27 @@ in
         ${cfg.appendConfig}
     '';
 
+    environment.etc."nginx/vhosts/vhosts.conf".text = ''
+      ${vhosts}
+
+      ${optionalString cfg.statusPage ''
+        server {
+          listen 80;
+          ${optionalString enableIPv6 "listen [::]:80;" }
+
+          server_name localhost;
+
+          location /nginx_status {
+            stub_status on;
+            access_log off;
+            allow 127.0.0.1;
+            ${optionalString enableIPv6 "allow ::1;"}
+            deny all;
+          }
+        }
+      ''}
+    '';
+
     systemd.services.nginx = {
       description = "Nginx Web Server";
       after = [ "network.target" ];
