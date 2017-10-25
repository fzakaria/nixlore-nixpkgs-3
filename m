From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sway module: more options
Date: Wed, 25 Oct 2017 17:15:57 +0000
Message-ID: <30800.patch.e18afa63b7e1@nixpkgs.nixlore.dev>
In-Reply-To: <30800@nixpkgs.nixlore.dev>
References: <30800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30800/commits/e18afa63b7e126445aa96a19d3a556c341d6b442
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/sway.nix | 59 ++++++++++++++++++++++++++++++---
 1 file changed, 55 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
index fc8a06d106ae..3591893ff3cc 100644
--- a/nixos/modules/programs/sway.nix
+++ b/nixos/modules/programs/sway.nix
@@ -1,13 +1,61 @@
 { config, pkgs, lib, ... }:
 
 with lib;
+
+let
+  cfg = config.programs.sway;
+  sway = pkgs.sway;
+
+  swayWrapped = pkgs.writeScriptBin "sway" ''
+    #! ${pkgs.stdenv.shell}
+    ${cfg.extraSessionCommands}
+    PATH="${sway}/bin:$PATH"
+    exec ${pkgs.dbus.dbus-launch} --exit-with-session "${sway}/bin/sway"
+  '';
+  swayJoined = pkgs.symlinkJoin {
+    name = "sway-wrapped";
+    paths = [ swayWrapped sway ];
+  };
+in
 {
-  options.programs.sway.enable = mkEnableOption "sway";
+  options.programs.sway = {
+    enable = mkEnableOption "sway";
+
+    extraSessionCommands = mkOption {
+      default     = "";
+      type        = types.lines;
+      example = ''
+        export XKB_DEFAULT_LAYOUT=us,ru
+        export XKB_DEFAULT_OPTIONS=grp:alt_shift_toggle,
+        export QT_QPA_PLATFORM=wayland
+        export QT_WAYLAND_DISABLE_WINDOWDECORATION="1"
+      '';
+      description = ''
+        Shell commands executed just before sway is started.
+      '';
+    };
 
-  config = mkIf config.programs.sway.enable {
-    environment.systemPackages = [ pkgs.sway pkgs.xwayland ];
+    extraPackages = mkOption {
+      type = with types; listOf package;
+      default = with pkgs; [ ];
+      example = literalExample ''
+        with pkgs; [
+          i3status
+          xwayland j4-dmenu-desktop dunst
+          qt5.qtwayland
+          imagemagick
+        ]
+      '';
+      description = ''
+        Extra packages to be installed system wide.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ swayJoined ] ++ cfg.extraPackages;
     security.wrappers.sway = {
-      source = "${pkgs.sway}/bin/sway";
+      source = "${swayJoined}/bin/sway";
       capabilities = "cap_sys_ptrace,cap_sys_tty_config=eip";
       owner = "root";
       group = "sway";
@@ -15,5 +63,8 @@ with lib;
     };
 
     users.extraGroups.sway = {};
+
+    hardware.opengl.enable = mkDefault true;
+    fonts.enableDefaultFonts = mkDefault true;
   };
 }
