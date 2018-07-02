From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gpsd-service: add services.gpsd.nowait option
Date: Mon, 02 Jul 2018 22:42:52 +0000
Message-ID: <42896.patch.57ed52d61f11@nixpkgs.nixlore.dev>
In-Reply-To: <42896@nixpkgs.nixlore.dev>
References: <42896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42896/commits/57ed52d61f11d01ed1f590ef4d2d9dbc0d740177
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gpsd.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/misc/gpsd.nix b/nixos/modules/services/misc/gpsd.nix
index 71de08609073..80f5501ec1d8 100644
--- a/nixos/modules/services/misc/gpsd.nix
+++ b/nixos/modules/services/misc/gpsd.nix
@@ -53,6 +53,14 @@ in
         '';
       };
 
+      nowait = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          don't wait for client connects to poll GPS
+        '';
+      };
+
       port = mkOption {
         type = types.int;
         default = 2947;
@@ -100,6 +108,7 @@ in
           ${pkgs.gpsd}/sbin/gpsd -D "${toString cfg.debugLevel}"  \
             -S "${toString cfg.port}"                             \
             ${if cfg.readonly then "-b" else ""}                  \
+            ${if cfg.nowait   then "-n" else ""}                  \
             "${cfg.device}"
         '';
       };
