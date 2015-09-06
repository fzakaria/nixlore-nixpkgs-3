From: "Geoffrey Reedy" <geoff@programmer-monk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i18n: Add option to set console keymap from xkb
Date: Sun, 06 Sep 2015 07:16:13 +0000
Message-ID: <9675.patch.20181fafc183@nixpkgs.nixlore.dev>
In-Reply-To: <9675@nixpkgs.nixlore.dev>
References: <9675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9675/commits/20181fafc18343108165d17345b5ee1adff742b4
X-GitHub-Login: greedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/i18n.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index 3622b21626b3..28c5a597f483 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -9,6 +9,23 @@ let
     locales = config.i18n.supportedLocales;
   };
 
+  xcfg = config.services.xserver;
+
+  ckbKeymap = pkgs.stdenv.mkDerivation {
+    name = "xkb-console-keymap";
+
+    buildInputs = with pkgs; [ ckbcomp ];
+
+    model = xcfg.xkbModel;
+    layout = xcfg.layout;
+    options = xcfg.xkbOptions;
+    variant = xcfg.xkbVariant;
+
+    buildCommand = ''
+      ${pkgs.ckbcomp}/bin/ckbcomp -model "$model" -layout "$layout" -option "$options" -variant "$variant" > $out
+    '';
+  };
+
 in
 
 {
@@ -52,6 +69,15 @@ in
         '';
       };
 
+      consoleUseXkbConfig = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          If set, configure the console keymap from the xserver keyboard
+          settings.
+        '';
+      };
+
       consoleKeyMap = mkOption {
         type = mkOptionType {
           name = "string or path";
@@ -74,6 +100,8 @@ in
 
   config = {
 
+    i18n.consoleKeyMap = mkIf config.i18n.consoleUseXkbConfig ckbKeymap;
+
     environment.systemPackages =
       optional (config.i18n.supportedLocales != []) glibcLocales;
 
