From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/languagetool: hardening and clarified description
Date: Thu, 02 Apr 2020 15:15:00 +0000
Message-ID: <84115.patch.b18505c47013@nixpkgs.nixlore.dev>
In-Reply-To: <84115@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115/commits/b18505c47013080e3ee840f619b11eb971bcd8f6
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/languagetool.nix        | 45 ++++++++++++++++---
 1 file changed, 39 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
index 5c6e8e0ccc94..343a3394086f 100644
--- a/nixos/modules/services/web-apps/languagetool.nix
+++ b/nixos/modules/services/web-apps/languagetool.nix
@@ -3,24 +3,30 @@ with lib;
 let
   cfg = config.services.languageToolHttp;
   format = pkgs.formats.toml { };
+  confDoc = "See languagetool-http-server --help for further details";
 in
 {
   options.services.languageToolHttp = {
     enable = mkEnableOption "the LanguagTool http server";
     allowBrowserPluginAccess = mkEnableOption "access from the browser plugin";
+    public = mkEnableOption ''
+      access this server from anywhere, not only localhost.
+      Note that it is reccomended to run this behind
+      a HTTPS reverse proxy like apache or ngnix
+    '';
     settings = mkOption {
       description = ''
-        Contents of the configuration file.
+        Contents of the configuration file. ${confDoc}
       '';
       inherit (format) type;
       default = { };
     };
     args = mkOption {
       description = ''
-        Arguments to be passed when starting the server.
+        Arguments to be passed when starting the server. ${confDoc}
       '';
       type = types.submodule {
-        freeformType = with types;attrsOf (oneOf [ int str bool ]);
+        freeformType = with types;attrsOf (oneOf [ int str path ]);
         options.port = mkOption {
           description = ''
             The port which the LanguageTool server listen.
@@ -36,12 +42,39 @@ in
   config = mkIf cfg.enable {
     services.languageToolHttp.args = {
       allow-origin = mkIf cfg.allowBrowserPluginAccess (mkDefault "*");
-      config = builtins.toString (format.generate "LanguageTool.cfg" cfg.settings);
+      config = format.generate "LanguageTool.cfg" cfg.settings;
+      public = mkIf cfg.public "";
     };
     systemd.services.languagetool-http = {
       wantedBy = [ "multi-user.target" ];
-      serviceConfig.ExecStart =
-        "${pkgs.languagetool}/bin/languagetool-http-server ${cli.toGNUCommandLineShell {} cfg.args}";
+      after = [ "network.target" ];
+      description = "LanguageTool HTTP server";
+      serviceConfig = {
+        User = "langtool";
+        Group = "langtool";
+        Type = "simple";
+        ExecStart = "${pkgs.languagetool}/bin/languagetool-http-server ${cli.toGNUCommandLineShell {} cfg.args}";
+        PrivateTmp = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        PrivateNetwork = !cfg.public;
+        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
+      };
+      confinement = {
+        enable = true;
+        # besides the config argument, the config file can refer to other
+        # files in some keys, including arbitrary spellcheck dicrtionaries
+        # with the lang-xx-dictPath (eg: lang-tr-dictPath=/path/to/tr.dic)
+        fullUnit = true;
+      };
+    };
+    users.users.langtool = {
+      isSystemUser = true;
+      group = "langtool";
     };
+    users.groups.langtool = { };
   };
 }
