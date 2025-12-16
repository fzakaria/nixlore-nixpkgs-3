From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] nixos/frigate: address gixy lints
Date: Tue, 16 Dec 2025 21:41:54 +0000
Message-ID: <471466.patch.d6a6acfe087f@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/d6a6acfe087f4be696f518a0883ddece9a47487b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed proxy_pass normalization and disabled header inheritance checks
until I can clarify the situation upstream.
---
 nixos/modules/services/video/frigate.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 86f9123dbff4..2f30b27b222a 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -297,6 +297,11 @@ in
   config = mkIf cfg.enable {
     services.nginx = {
       enable = true;
+      checkConfig.skips = [
+        # all headers are redefined in full, no option to define inherit
+        # behavior for proxy_set_header exists
+        "proxy_set_header_redefinition"
+      ];
       additionalModules = with pkgs.nginxModules; [
         develkit
         rtmp
@@ -467,7 +472,7 @@ in
             '';
           };
           "/ws" = {
-            proxyPass = "http://frigate-mqtt-ws/";
+            proxyPass = "http://frigate-mqtt-ws";
             recommendedProxySettings = true;
             extraConfig =
               nginxAuthRequest
@@ -477,7 +482,7 @@ in
                 proxy_set_header Connection $frigate_forward_connection;
               '';
           };
-          "/live/jsmpeg" = {
+          "/live/jsmpeg/" = {
             proxyPass = "http://frigate-jsmpeg/";
             recommendedProxySettings = true;
             extraConfig =
@@ -584,6 +589,7 @@ in
                     ${nginxAuthRequest}
                     proxy_pass http://frigate-api/vod/;
                     proxy_cache off;
+                    add_header_inherit off;
                     add_header Cache-Control "no-store";
                     ${nginxProxySettings}
                 }
@@ -616,6 +622,7 @@ in
                     ${nginxAuthRequest}
                     access_log off;
                     rewrite ^/api(/.*)$ $1 break;
+                    add_header_inherit off;
                     add_header Cache-Control "no-store";
                     proxy_pass http://frigate-api;
                     ${nginxProxySettings}
@@ -625,6 +632,7 @@ in
                     ${nginxAuthRequest}
                     access_log off;
                     rewrite ^/api(/.*)$ $1 break;
+                    add_header_inherit off;
                     add_header Cache-Control "no-store";
                     proxy_pass http://frigate-api;
                     ${nginxProxySettings}
