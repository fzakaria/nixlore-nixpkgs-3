From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/phpfpm: add option listenTCP
Date: Sun, 30 Jun 2019 20:50:50 +0000
Message-ID: <63962.patch.e949b3558c99@nixpkgs.nixlore.dev>
In-Reply-To: <63962@nixpkgs.nixlore.dev>
References: <63962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63962/commits/e949b3558c9968f3e20faa4ab652da881eb9f8bc
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/phpfpm/default.nix       | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 0a834d87ee46..05677479daac 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -22,7 +22,8 @@ let
     ${cfg.globalExtraConfig}
 
     [${pool}]
-    listen = /run/phpfpm-${pool}/${cfg.pools.${pool}.socketName}.sock
+    ${optionalString (cfg.pools.${pool}.listenTCP == "") "listen = /run/phpfpm-${pool}/${cfg.pools.${pool}.socketName}.sock"}
+    ${optionalString (cfg.pools.${pool}.listenTCP != "") "listen = ${cfg.pools.${pool}.listenTCP}"}
     ${cfg.pools.${pool}.extraConfig}
   '';
 
@@ -76,7 +77,17 @@ in {
               type = types.str;
               example = "php-fpm";
               description = ''
-                The address on which to accept FastCGI requests.
+                The socket name on which to accept FastCGI requests.
+                Socket opens at path "/run/phpfpm-''${pool}/''${socketName}.sock"
+              '';
+            };
+
+            listenTCP = mkOption {
+              type = types.str;
+              default = "";
+              example = "127.0.0.1:9000";
+              description = ''
+                The network address on which to accept FastCGI requests.
               '';
             };
 
