From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/languagetool: now config is correctly serialized as java properties
Date: Thu, 02 Apr 2020 15:15:05 +0000
Message-ID: <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
In-Reply-To: <84115@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115/commits/bcd463ce85cf38a5d22394f354fe0b1abcd139f5
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/languagetool.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
index b4e1a0d9b152..ccb56b9a98a5 100644
--- a/nixos/modules/services/web-apps/languagetool.nix
+++ b/nixos/modules/services/web-apps/languagetool.nix
@@ -2,7 +2,6 @@
 with lib;
 let
   cfg = config.services.languageToolHttp;
-  format = pkgs.formats.toml { };
   confDoc = "See languagetool-http-server --help for further details";
 in
 {
@@ -18,7 +17,7 @@ in
       description = ''
         Content of the configuration file. ${confDoc}
       '';
-      inherit (format) type;
+      type = with lib.types;attrsOf (oneOf [ str bool path int ]);
       default = { };
     };
     args = mkOption {
@@ -42,7 +41,11 @@ in
   config = mkIf cfg.enable {
     services.languageToolHttp.args = {
       allow-origin = mkIf cfg.allowBrowserPluginAccess (mkDefault "*");
-      config = format.generate "LanguageTool.cfg" cfg.settings;
+      config = pkgs.writeText "language-tool.properties"
+        (with lib; concatStringSep "\n" (mapAttrsToList
+          (n: v: "${n}=${with builtins;
+          if isBool v then toJSON v else toString v}")
+          cfg.settings));
       public = mkIf cfg.public "";
     };
     systemd.services.languagetool-http = {
