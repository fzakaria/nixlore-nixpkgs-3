From: "thislooksfun" <tlf@thislooks.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/calibre-web: add options.logLevel
Date: Tue, 29 Dec 2026 05:48:29 +0000
Message-ID: <608816.patch.2291f983c5b3@nixpkgs.nixlore.dev>
In-Reply-To: <608816@nixpkgs.nixlore.dev>
References: <608816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608816/commits/2291f983c5b348b59e149eea18d564436b514e18
X-GitHub-Login: thislooksfun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it is possible to change the log level via the web interface,
doing so requires the web interface to be reachable, and for the
settings to be saveable, which might not be the case if you are trying
to get to the debug logs. Also it isn't declarative.
---
 .../modules/services/web-apps/calibre-web.nix | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
index b40ecea9b4c6..775b379d5726 100644
--- a/nixos/modules/services/web-apps/calibre-web.nix
+++ b/nixos/modules/services/web-apps/calibre-web.nix
@@ -9,6 +9,15 @@ let
   cfg = config.services.calibre-web;
   dataDir = if lib.hasPrefix "/" cfg.dataDir then cfg.dataDir else "/var/lib/${cfg.dataDir}";
 
+  logLevel =
+    {
+      debug = 10;
+      info = 20;
+      warning = 30;
+      error = 40;
+    }
+    .${cfg.options.logLevel} or null;
+
   inherit (lib)
     concatStringsSep
     mkEnableOption
@@ -111,6 +120,22 @@ in
           '';
         };
 
+        logLevel = mkOption {
+          type = types.nullOr (
+            types.enum [
+              "debug"
+              "info"
+              "warning"
+              "error"
+            ]
+          );
+          default = null;
+          description = ''
+            Log level
+          '';
+          example = "info";
+        };
+
         reverseProxyAuth = {
           enable = mkOption {
             type = types.bool;
@@ -167,6 +192,9 @@ in
             "config_binariesdir = '${cfg.calibrePackage}/bin/'"
           ]
           ++ optional cfg.options.enableKepubify "config_kepubifypath = '${pkgs.kepubify}/bin/kepubify'"
+          ++ optional (
+            logLevel != null
+          ) "config_log_level = '${toString logLevel}'"
         );
       in
       {
