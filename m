From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/movim: H2O paths use lists
Date: Fri, 01 Jan 2027 07:20:27 +0000
Message-ID: <610066.patch.ee6ce6acad1f@nixpkgs.nixlore.dev>
In-Reply-To: <610066@nixpkgs.nixlore.dev>
References: <610066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610066/commits/ee6ce6acad1fa5977fb7e9c203ce4594cfe49c21
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

List allow users to get around Nix ordering keys by name, but H2O the
order matters
---
 nixos/modules/services/web-apps/movim.nix | 52 +++++++++++++----------
 1 file changed, 29 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index f7dc06377c05..d355079e7d87 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -651,29 +651,35 @@ in
           {
             settings = {
               paths = {
-                "/ws/" = {
-                  "proxy.preserve-host" = "ON";
-                  "proxy.tunnel" = "ON";
-                  "proxy.reverse.url" = "http://${cfg.settings.DAEMON_INTERFACE}:${toString cfg.port}/";
-                };
-                "/" = {
-                  "file.dir" = "${package}/share/php/movim/public";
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
+                    "file.dir" = "${package}/share/php/movim/public";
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
