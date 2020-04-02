From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] fixing style in languagetool.nix
Date: Thu, 02 Apr 2020 15:14:57 +0000
Message-ID: <84115.patch.3c2a4ca2c9fc@nixpkgs.nixlore.dev>
In-Reply-To: <84115@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115/commits/3c2a4ca2c9fcf8c64912997e908582a0bb4e8ab0
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/languagetool.nix        | 41 ++++++++++---------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
index 6c195ba9de78..00fa8cbe0cb1 100644
--- a/nixos/modules/services/web-apps/languagetool.nix
+++ b/nixos/modules/services/web-apps/languagetool.nix
@@ -1,16 +1,9 @@
-{config, pkgs, lib, ...}:
+{ config, pkgs, lib, ... }:
 with lib;
 {
   options.services.languageToolHttp = {
     enable = mkEnableOption "the LanguagTool http server";
-    port = mkOption {
-      description = ''
-        The port which the LanguageTool server listen.
-      '';
-      type = types.port;
-      default = 8081;
-    };
-    address = mkOption{
+    address = mkOption {
       description = ''
         The address on which the server listen.
       '';
@@ -22,29 +15,37 @@ with lib;
       description = ''
         Arguments to be passed when starting the server.
       '';
-      #TODO: GNU commandline type
-      type = with types;attrsOf (oneOf [ int str bool ]);
+      type = types.submodule {
+        freeformType = with types;attrsOf (oneOf [ int str bool ]);
+        options.port = mkOption {
+          description = ''
+            The port which the LanguageTool server listen.
+          '';
+          type = types.port;
+          default = 8081;
+        };
+      };
       default = { };
     };
   };
-  
-  config = 
+
+  config =
     let
       cfg = config.services.languageToolHttp;
-    in {
+    in
+    {
       services.languageToolHttp.args = {
-        allow-origin = 
-        mkIf cfg.allowBrowserPluginAccess (mkDefault "*");
-        port = mkDefault cfg.port;
+        allow-origin =
+          mkIf cfg.allowBrowserPluginAccess (mkDefault "*");
       };
       #TODO:socket activation
       # systemd.sockets.languagetool-http = {
-      #   socketConfig.ListenStream = with cfg;["${address}:${toString port}"];
+      #   socketConfig.ListenStream = with cfg;["${address}:${toString args.port}"];
       # };
       systemd.services.languagetool-http = {
         wantedBy = [ "multi-user.target" ];
-        serviceConfig.ExecStart = 
+        serviceConfig.ExecStart =
           "${pkgs.languagetool}/bin/languagetool-http-server ${cli.toGNUCommandLineShell {} cfg.args}";
       };
     };
-}
\ No newline at end of file
+}
