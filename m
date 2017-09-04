From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx service: enable websocket proxy support with recommendedProxySettings
Date: Mon, 04 Sep 2017 16:27:46 +0000
Message-ID: <28981.patch.b1da432c56bf@nixpkgs.nixlore.dev>
In-Reply-To: <28981@nixpkgs.nixlore.dev>
References: <28981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28981/commits/b1da432c56bf747b96aee75f731a56f4c6d52e34
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means the forwarding connection will always be HTTP/1.1 which seems
reasonable these days.

Further it passes allong the Upgrade header to the upstream proxy.
---
 nixos/modules/services/web-servers/nginx/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 97511aac9737..8b31e5657703 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -27,6 +27,8 @@ let
     proxy_set_header        X-Forwarded-Host $host;
     proxy_set_header        X-Forwarded-Server $host;
     proxy_set_header        Accept-Encoding "";
+    proxy_set_header        Upgrade $http_upgrade;
+    proxy_set_header        Connection "upgrade";
   '';
 
   upstreamConfig = toString (flip mapAttrsToList cfg.upstreams (name: upstream: ''
@@ -97,7 +99,7 @@ let
         proxy_connect_timeout   90;
         proxy_send_timeout      90;
         proxy_read_timeout      90;
-        proxy_http_version      1.0;
+        proxy_http_version      1.1;
         include ${recommendedProxyConfig};
       ''}
 
