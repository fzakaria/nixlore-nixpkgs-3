From: "Julien Langlois" <yourstruly@julienlanglois.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Code review: fix options.
Date: Mon, 23 Apr 2018 07:55:59 +0000
Message-ID: <39358.patch.ae8679f82000@nixpkgs.nixlore.dev>
In-Reply-To: <39358@nixpkgs.nixlore.dev>
References: <39358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39358/commits/ae8679f82000d54c790ff1e1edca79d625c82021
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/hitch/default.nix    | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-servers/hitch/default.nix b/nixos/modules/services/web-servers/hitch/default.nix
index b29f64743cf2..895d02827f71 100644
--- a/nixos/modules/services/web-servers/hitch/default.nix
+++ b/nixos/modules/services/web-servers/hitch/default.nix
@@ -1,12 +1,13 @@
 { config, lib, pkgs, ...}:
 let
   cfg = config.services.hitch;
+  ocspDir = lib.optionalString cfg.ocsp-stapling.enabled "/var/cache/hitch/ocsp";
   hitchConfig = with lib; pkgs.writeText "hitch.conf" (concatStringsSep "\n" [
     ("backend = \"${cfg.backend}\"")
-    ("frontend = \"${cfg.frontend}\"")
+    (concatMapStrings (s: "frontend = \"${s}\"\n") cfg.frontend)
     (concatMapStrings (s: "pem-file = \"${s}\"\n") cfg.pem-files)
     ("ciphers = \"${cfg.ciphers}\"")
-    ("ocsp-dir = \"${cfg.ocspStaplingDir}\"")
+    ("ocsp-dir = \"${ocspDir}\"")
     "user = \"${cfg.user}\""
     "group = \"${cfg.group}\""
     cfg.extraConfig
@@ -39,6 +40,7 @@ with lib;
           The port and interface of the listen endpoint in the
 +         form [HOST]:PORT[+CERT].
         '';
+        apply = toList;
       };
 
       pem-files = mkOption {
@@ -47,10 +49,12 @@ with lib;
         description = "PEM files to use";
       };
 
-      ocspStaplingDir = mkOption {
-        type = types.path;
-        default = "/var/run/hitch/ocsp-cache";
-        description = "The location of the OCSP Stapling cache";
+      ocsp-stapling = {
+        enabled = mkOption {
+          type = types.bool;
+          default = true;
+          description = "Whether to enable OCSP Stapling";
+        };
       };
 
       user = mkOption {
@@ -82,9 +86,10 @@ with lib;
       after = [ "network.target" ];
       preStart = ''
         ${pkgs.hitch}/sbin/hitch -t --config ${hitchConfig}
-        mkdir -p ${cfg.ocspStaplingDir}
-        chown -R hitch:hitch ${cfg.ocspStaplingDir}
-      '';
+      '' + (optionalString cfg.ocsp-stapling.enabled ''
+        mkdir -p ${ocspDir}
+        chown -R hitch:hitch ${ocspDir}
+      '');
       serviceConfig = {
         Type = "forking";
         ExecStart = "${pkgs.hitch}/sbin/hitch --daemon --config ${hitchConfig}";
