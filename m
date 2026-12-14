From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: resolve GHSA-mfpr-ww27-42p4
Date: Mon, 14 Dec 2026 20:33:24 +0000
Message-ID: <602475.patch.a27c783a22a0@nixpkgs.nixlore.dev>
In-Reply-To: <602475@nixpkgs.nixlore.dev>
References: <602475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602475/commits/a27c783a22a082068f628c3c2cc5ae366354dae7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6cdb672e470cef2bc426ea259ca692bbfacc13a9)
---
 nixos/modules/services/video/frigate.nix | 48 +++++++++++++++++++-----
 1 file changed, 39 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 7e613794e6f3..d96424ed280f 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -469,19 +469,28 @@ in
           "/ws" = {
             proxyPass = "http://frigate-mqtt-ws/";
             recommendedProxySettings = true;
-            proxyWebsockets = true;
-            extraConfig = nginxAuthRequest + nginxProxySettings;
+            extraConfig =
+              nginxAuthRequest
+              + nginxProxySettings
+              + ''
+                proxy_set_header Upgrade $frigate_forward_upgrade;
+                proxy_set_header Connection $frigate_forward_connection;
+              '';
           };
           "/live/jsmpeg" = {
             proxyPass = "http://frigate-jsmpeg/";
             recommendedProxySettings = true;
-            proxyWebsockets = true;
-            extraConfig = nginxAuthRequest + nginxProxySettings;
+            extraConfig =
+              nginxAuthRequest
+              + nginxProxySettings
+              + ''
+                proxy_set_header Upgrade $frigate_forward_upgrade;
+                proxy_set_header Connection $frigate_forward_connection;
+              '';
           };
           # frigate lovelace card uses this path
           "/live/mse/api/ws" = {
             proxyPass = "http://frigate-go2rtc/api/ws";
-            proxyWebsockets = true;
             recommendedProxySettings = true;
             extraConfig =
               nginxAuthRequest
@@ -492,11 +501,12 @@ in
                 limit_except GET {
                     deny  all;
                 }
+                proxy_set_header Upgrade $frigate_forward_upgrade;
+                proxy_set_header Connection $frigate_forward_connection;
               '';
           };
           "/live/webrtc/api/ws" = {
             proxyPass = "http://frigate-go2rtc/api/ws";
-            proxyWebsockets = true;
             recommendedProxySettings = true;
             extraConfig =
               nginxAuthRequest
@@ -507,6 +517,8 @@ in
                 limit_except GET {
                     deny  all;
                 }
+                proxy_set_header Upgrade $frigate_forward_upgrade;
+                proxy_set_header Connection $frigate_forward_connection;
               '';
           };
           # pass through go2rtc player
@@ -525,7 +537,6 @@ in
           # integrationn uses this to add webrtc candidate
           "/api/go2rtc/webrtc" = {
             proxyPass = "http://frigate-go2rtc/api/webrtc";
-            proxyWebsockets = true;
             recommendedProxySettings = true;
             extraConfig =
               nginxAuthRequest
@@ -536,6 +547,8 @@ in
                 limit_except POST {
                     deny  all;
                 }
+                proxy_set_header Upgrade $frigate_forward_upgrade;
+                proxy_set_header Connection $frigate_forward_connection;
               '';
           };
           "~* /api/.*\\.(jpg|jpeg|png|webp|gif)$" = {
@@ -564,7 +577,7 @@ in
                 proxy_cache_use_stale updating;
                 proxy_cache_valid 200 5s;
                 proxy_cache_bypass $http_x_cache_bypass;
-                proxy_no_cache $should_not_cache;
+                proxy_no_cache $frigate_should_not_cache;
                 add_header X-Cache-Status $upstream_cache_status;
 
                 location /api/vod/ {
@@ -717,13 +730,30 @@ in
                 }
             }
         }
+
       '';
       appendHttpConfig = ''
         # frigate
-        map $sent_http_content_type $should_not_cache {
+        map $sent_http_content_type $frigate_should_not_cache {
           'application/json' 0;
           default 1;
         }
+
+        # Only a WebSocket handshake to a backend that serves WebSockets is forwarded
+        # as an upgrade. The API has no upgrade routes, and an HTTP server that is
+        # sent an Upgrade header it does not act on may leave the request body
+        # unread and parse it as the next request on the connection.
+        map "$proxy_host:$http_upgrade" $frigate_forward_upgrade {
+            volatile;
+            default "";
+            "~*^(mqtt_ws|jsmpeg|go2rtc):websocket$" "websocket";
+        }
+        # An empty Connection header keeps upstream connections reusable
+        map $frigate_forward_upgrade $frigate_forward_connection {
+            volatile;
+            default "";
+            "websocket" "Upgrade";
+        }
       '';
     };
 
