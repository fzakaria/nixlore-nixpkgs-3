From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] nixos/languagetool-http: added services.languageToolHttp option
Date: Thu, 02 Apr 2020 15:14:56 +0000
Message-ID: <84115.patch.84cd9b20b7ce@nixpkgs.nixlore.dev>
In-Reply-To: <84115@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115/commits/84cd9b20b7ce387177fe01bc1d0a9e06ead2b439
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/web-apps/languagetool.nix        | 50 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/languagetool.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c8b45724b3c1..207a6507b606 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1022,6 +1022,7 @@
   ./services/web-apps/lemmy.nix
   ./services/web-apps/invidious.nix
   ./services/web-apps/invoiceplane.nix
+  ./services/web-apps/languagetool.nix
   ./services/web-apps/limesurvey.nix
   ./services/web-apps/mastodon.nix
   ./services/web-apps/mattermost.nix
diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
new file mode 100644
index 000000000000..6c195ba9de78
--- /dev/null
+++ b/nixos/modules/services/web-apps/languagetool.nix
@@ -0,0 +1,50 @@
+{config, pkgs, lib, ...}:
+with lib;
+{
+  options.services.languageToolHttp = {
+    enable = mkEnableOption "the LanguagTool http server";
+    port = mkOption {
+      description = ''
+        The port which the LanguageTool server listen.
+      '';
+      type = types.port;
+      default = 8081;
+    };
+    address = mkOption{
+      description = ''
+        The address on which the server listen.
+      '';
+      default = "127.0.0.1";
+      type = types.str;
+    };
+    allowBrowserPluginAccess = mkEnableOption "access from the browser plugin";
+    args = mkOption {
+      description = ''
+        Arguments to be passed when starting the server.
+      '';
+      #TODO: GNU commandline type
+      type = with types;attrsOf (oneOf [ int str bool ]);
+      default = { };
+    };
+  };
+  
+  config = 
+    let
+      cfg = config.services.languageToolHttp;
+    in {
+      services.languageToolHttp.args = {
+        allow-origin = 
+        mkIf cfg.allowBrowserPluginAccess (mkDefault "*");
+        port = mkDefault cfg.port;
+      };
+      #TODO:socket activation
+      # systemd.sockets.languagetool-http = {
+      #   socketConfig.ListenStream = with cfg;["${address}:${toString port}"];
+      # };
+      systemd.services.languagetool-http = {
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig.ExecStart = 
+          "${pkgs.languagetool}/bin/languagetool-http-server ${cli.toGNUCommandLineShell {} cfg.args}";
+      };
+    };
+}
\ No newline at end of file
