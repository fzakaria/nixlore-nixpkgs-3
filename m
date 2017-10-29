From: "Brice Waegeneire" <brice.wge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emojione: add fontconfig option
Date: Sun, 29 Oct 2017 18:53:43 +0000
Message-ID: <30936.patch.1d7d865e4a10@nixpkgs.nixlore.dev>
In-Reply-To: <30936@nixpkgs.nixlore.dev>
References: <30936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30936/commits/1d7d865e4a100625e2c29c6ac3c677eed91c7860
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../config/fonts/fontconfig-emojione.nix      | 56 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 pkgs/data/fonts/emojione/default.nix          |  1 +
 3 files changed, 58 insertions(+)
 create mode 100644 nixos/modules/config/fonts/fontconfig-emojione.nix

diff --git a/nixos/modules/config/fonts/fontconfig-emojione.nix b/nixos/modules/config/fonts/fontconfig-emojione.nix
new file mode 100644
index 000000000000..e5344c2255db
--- /dev/null
+++ b/nixos/modules/config/fonts/fontconfig-emojione.nix
@@ -0,0 +1,56 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let fcBool = x: if x then "<bool>true</bool>" else "<bool>false</bool>";
+
+    cfg = config.fonts.fontconfig.emojione;
+
+    latestVersion  = pkgs.fontconfig.configVersion;
+
+    # The configuration to be included in /etc/font/
+    confPkg = pkgs.runCommand "font-emojione-conf" {} ''
+      support_folder=$out/etc/fonts/conf.d
+      latest_folder=$out/etc/fonts/${latestVersion}/conf.d
+
+      mkdir -p $support_folder
+      mkdir -p $latest_folder
+
+
+      # fontconfig emojione configuration file
+      ln -s ${pkgs.emojione}/etc/fonts/conf.d/56-emojione-color.conf \
+            $support_folder
+      ln -s ${pkgs.emojione}/etc/fonts/conf.d/56-emojione-color.conf \
+            $latest_folder
+    '';
+
+in
+{
+
+  options = {
+
+    fonts = {
+
+      fontconfig = {
+
+        emojione = {
+          enable = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              Enable emojione settings.
+            '';
+          };
+        };
+      };
+    };
+
+  };
+
+  config = mkIf (config.fonts.fontconfig.enable && cfg.enable) {
+
+    fonts.fontconfig.confPackages = [ confPkg ];
+
+  };
+
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6f00a97dd3ff..5dcb65781cc4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2,6 +2,7 @@
   ./config/debug-info.nix
   ./config/fonts/corefonts.nix
   ./config/fonts/fontconfig.nix
+  ./config/fonts/fontconfig-emojione.nix
   ./config/fonts/fontconfig-penultimate.nix
   ./config/fonts/fontconfig-ultimate.nix
   ./config/fonts/fontdir.nix
diff --git a/pkgs/data/fonts/emojione/default.nix b/pkgs/data/fonts/emojione/default.nix
index 560aed970bbf..c7041bd23b32 100644
--- a/pkgs/data/fonts/emojione/default.nix
+++ b/pkgs/data/fonts/emojione/default.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     install -Dm755 build/EmojiOneColor-SVGinOT.ttf $out/share/fonts/truetype/EmojiOneColor-SVGinOT.ttf
+    install -Dm755 linux/fontconfig/56-emojione-color.conf $out/etc/fonts/conf.d/56-emojione-color.conf
   '';
 
   meta = with stdenv.lib; {
