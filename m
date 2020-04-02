From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/languagetool: added config file generation
Date: Thu, 02 Apr 2020 15:14:58 +0000
Message-ID: <84115.patch.73a7114caa25@nixpkgs.nixlore.dev>
In-Reply-To: <84115@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115/commits/73a7114caa2529d65b832f091e91cb66911107a1
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/languagetool.nix        | 42 +++++++++----------
 1 file changed, 19 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
index 00fa8cbe0cb1..5c6e8e0ccc94 100644
--- a/nixos/modules/services/web-apps/languagetool.nix
+++ b/nixos/modules/services/web-apps/languagetool.nix
@@ -1,16 +1,20 @@
 { config, pkgs, lib, ... }:
 with lib;
+let
+  cfg = config.services.languageToolHttp;
+  format = pkgs.formats.toml { };
+in
 {
   options.services.languageToolHttp = {
     enable = mkEnableOption "the LanguagTool http server";
-    address = mkOption {
+    allowBrowserPluginAccess = mkEnableOption "access from the browser plugin";
+    settings = mkOption {
       description = ''
-        The address on which the server listen.
+        Contents of the configuration file.
       '';
-      default = "127.0.0.1";
-      type = types.str;
+      inherit (format) type;
+      default = { };
     };
-    allowBrowserPluginAccess = mkEnableOption "access from the browser plugin";
     args = mkOption {
       description = ''
         Arguments to be passed when starting the server.
@@ -29,23 +33,15 @@ with lib;
     };
   };
 
-  config =
-    let
-      cfg = config.services.languageToolHttp;
-    in
-    {
-      services.languageToolHttp.args = {
-        allow-origin =
-          mkIf cfg.allowBrowserPluginAccess (mkDefault "*");
-      };
-      #TODO:socket activation
-      # systemd.sockets.languagetool-http = {
-      #   socketConfig.ListenStream = with cfg;["${address}:${toString args.port}"];
-      # };
-      systemd.services.languagetool-http = {
-        wantedBy = [ "multi-user.target" ];
-        serviceConfig.ExecStart =
-          "${pkgs.languagetool}/bin/languagetool-http-server ${cli.toGNUCommandLineShell {} cfg.args}";
-      };
+  config = mkIf cfg.enable {
+    services.languageToolHttp.args = {
+      allow-origin = mkIf cfg.allowBrowserPluginAccess (mkDefault "*");
+      config = builtins.toString (format.generate "LanguageTool.cfg" cfg.settings);
+    };
+    systemd.services.languagetool-http = {
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig.ExecStart =
+        "${pkgs.languagetool}/bin/languagetool-http-server ${cli.toGNUCommandLineShell {} cfg.args}";
     };
+  };
 }
