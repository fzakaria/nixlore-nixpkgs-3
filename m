From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] nixos/movim: H2O paths use lists
Date: Sat, 21 Nov 2026 05:45:53 +0000
Message-ID: <591174.patch.ad5c3d7d9380@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/ad5c3d7d938054ee20dff6ae9eb57945c3eeaa5b
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

List allow users to get around Nix orderering keys by name, but H2O the
order matters
---
 nixos/modules/services/web-apps/movim.nix | 52 +++++++++++++----------
 1 file changed, 29 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 454a8a3bbd27..3aff8a4561f8 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -687,29 +687,35 @@ in
           {
             settings = {
               paths = {
-                "/ws/" = {
-                  "proxy.preserve-host" = "ON";
-                  "proxy.tunnel" = "ON";
-                  "proxy.reverse.url" = "http://${cfg.settings.DAEMON_INTERFACE}:${toString cfg.port}/";
-                };
-                "/" = {
-                  "file.dir" = "${cfg.finalPackage}/share/php/movim/public";
-                  "file.index" = [
-                    "index.php"
-                    "index.html"
-                  ];
-                  redirect = {
-                    url = "/index.php/";
-                    internal = "YES";
-                    status = 307;
-                  };
-                  "header.set" = [
-                    "Content-Security-Policy: ${movimCSP}"
-                  ];
-                }
-                // lib.optionalAttrs (with cfg.precompressStaticFiles; brotli.enable || gzip.enable) {
-                  "file.send-compressed" = "ON";
-                };
+                "/ws/" = [
+                  {
+                    "proxy.preserve-host" = "ON";
+                    "proxy.tunnel" = "ON";
+                    "proxy.reverse.url" = "http://${cfg.settings.DAEMON_INTERFACE}:${toString cfg.port}/";
+                  }
+                ];
+                "/" = [
+                  {
+                    "file.dir" = "${cfg.finalPackage}/share/php/movim/public";
+                    "file.index" = [
+                      "index.php"
+                      "index.html"
+                    ];
+                    redirect = {
+                      url = "/index.php/";
+                      internal = "YES";
+                      status = 307;
+                    };
+                    "header.set" = [
+                      "Content-Security-Policy: ${movimCSP}"
+                    ];
+                  }
+                ]
+                ++ lib.optionals (with cfg.precompressStaticFiles; brotli.enable || gzip.enable) [
+                  {
+                    "file.send-compressed" = "ON";
+                  }
+                ];
               };
               "file.custom-handler" = {
                 extension = [ ".php" ];
