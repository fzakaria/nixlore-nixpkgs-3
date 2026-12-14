From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/river-classic: `river` -> `river-classic`
Date: Mon, 14 Dec 2026 04:57:52 +0000
Message-ID: <602184.patch.fa61c3778d87@nixpkgs.nixlore.dev>
In-Reply-To: <602184@nixpkgs.nixlore.dev>
References: <602184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602184/commits/fa61c3778d879230d2fe5ebf2392a39ab621bd9c
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyu@yiyuzhou.io>
---
 nixos/modules/module-list.nix                 |   2 +-
 .../programs/wayland/river-classic.nix        | 103 ++++++++++++++++++
 nixos/modules/programs/wayland/river.nix      | 103 ------------------
 3 files changed, 104 insertions(+), 104 deletions(-)
 create mode 100644 nixos/modules/programs/wayland/river-classic.nix
 delete mode 100644 nixos/modules/programs/wayland/river.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 149e80a60f7a..9dba63573915 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -383,7 +383,7 @@
   ./programs/wayland/niri.nix
   ./programs/wayland/noctalia.nix
   ./programs/wayland/pinnacle.nix
-  ./programs/wayland/river.nix
+  ./programs/wayland/river-classic.nix
   ./programs/wayland/sway.nix
   ./programs/wayland/umbriel.nix
   ./programs/wayland/uwsm.nix
diff --git a/nixos/modules/programs/wayland/river-classic.nix b/nixos/modules/programs/wayland/river-classic.nix
new file mode 100644
index 000000000000..6e8a811e549c
--- /dev/null
+++ b/nixos/modules/programs/wayland/river-classic.nix
@@ -0,0 +1,103 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.river-classic;
+
+  wayland-lib = import ./lib.nix { inherit lib; };
+in
+{
+  options.programs.river-classic = {
+    enable = lib.mkEnableOption "river-classic, a dynamic tiling Wayland compositor";
+
+    package =
+      lib.mkPackageOption pkgs "river-classic" {
+        nullable = true;
+        extraDescription = ''
+          If the package is not overridable with `xwaylandSupport`, then the module option
+          {option}`xwayland` will have no effect.
+
+          Set to `null` to not add any River package to your path.
+          This should be done if you want to use the Home Manager River module to install River.
+        '';
+      }
+      // {
+        apply =
+          p:
+          if p == null then
+            null
+          else
+            wayland-lib.genFinalPackage p {
+              xwaylandSupport = cfg.xwayland.enable;
+            };
+      };
+
+    xwayland.enable = lib.mkEnableOption "XWayland" // {
+      default = true;
+    };
+
+    extraPackages = lib.mkOption {
+      type = with lib.types; listOf package;
+      default = with pkgs; [
+        swaylock
+        foot
+        dmenu
+      ];
+      defaultText = lib.literalExpression ''
+        with pkgs; [ swaylock foot dmenu ];
+      '';
+      example = lib.literalExpression ''
+        with pkgs; [ alacritty rofi light ]
+      '';
+      description = ''
+        Extra packages to be installed system wide. See
+        [Common X11 apps used on i3 with Wayland alternatives](https://github.com/swaywm/sway/wiki/i3-Migration-Guide#common-x11-apps-used-on-i3-with-wayland-alternatives)
+        for a list of useful software.
+      '';
+    };
+  };
+
+  imports = [
+    (lib.mkRenamedOptionModule [ "programs" "river" "enable" ] [ "programs" "river-classic" "enable" ])
+    (lib.mkRenamedOptionModule
+      [ "programs" "river" "package" ]
+      [ "programs" "river-classic" "package" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "programs" "river" "xwayland" "enable" ]
+      [ "programs" "river-classic" "xwayland" "enable" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "programs" "river" "extraPackages" ]
+      [ "programs" "river-classic" "extraPackages" ]
+    )
+  ];
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = lib.optional (cfg.package != null) cfg.package ++ cfg.extraPackages;
+
+        # To make a river session available if a display manager like SDDM is enabled:
+        services.displayManager.sessionPackages = lib.optional (cfg.package != null) cfg.package;
+
+        # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1050913
+        xdg.portal.config.river.default = lib.mkDefault [
+          "wlr"
+          "gtk"
+        ];
+      }
+
+      (import ./wayland-session.nix {
+        inherit lib pkgs;
+        enableXWayland = cfg.xwayland.enable;
+      })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [ GaetanLepage ];
+}
diff --git a/nixos/modules/programs/wayland/river.nix b/nixos/modules/programs/wayland/river.nix
deleted file mode 100644
index 6e8a811e549c..000000000000
--- a/nixos/modules/programs/wayland/river.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.programs.river-classic;
-
-  wayland-lib = import ./lib.nix { inherit lib; };
-in
-{
-  options.programs.river-classic = {
-    enable = lib.mkEnableOption "river-classic, a dynamic tiling Wayland compositor";
-
-    package =
-      lib.mkPackageOption pkgs "river-classic" {
-        nullable = true;
-        extraDescription = ''
-          If the package is not overridable with `xwaylandSupport`, then the module option
-          {option}`xwayland` will have no effect.
-
-          Set to `null` to not add any River package to your path.
-          This should be done if you want to use the Home Manager River module to install River.
-        '';
-      }
-      // {
-        apply =
-          p:
-          if p == null then
-            null
-          else
-            wayland-lib.genFinalPackage p {
-              xwaylandSupport = cfg.xwayland.enable;
-            };
-      };
-
-    xwayland.enable = lib.mkEnableOption "XWayland" // {
-      default = true;
-    };
-
-    extraPackages = lib.mkOption {
-      type = with lib.types; listOf package;
-      default = with pkgs; [
-        swaylock
-        foot
-        dmenu
-      ];
-      defaultText = lib.literalExpression ''
-        with pkgs; [ swaylock foot dmenu ];
-      '';
-      example = lib.literalExpression ''
-        with pkgs; [ alacritty rofi light ]
-      '';
-      description = ''
-        Extra packages to be installed system wide. See
-        [Common X11 apps used on i3 with Wayland alternatives](https://github.com/swaywm/sway/wiki/i3-Migration-Guide#common-x11-apps-used-on-i3-with-wayland-alternatives)
-        for a list of useful software.
-      '';
-    };
-  };
-
-  imports = [
-    (lib.mkRenamedOptionModule [ "programs" "river" "enable" ] [ "programs" "river-classic" "enable" ])
-    (lib.mkRenamedOptionModule
-      [ "programs" "river" "package" ]
-      [ "programs" "river-classic" "package" ]
-    )
-    (lib.mkRenamedOptionModule
-      [ "programs" "river" "xwayland" "enable" ]
-      [ "programs" "river-classic" "xwayland" "enable" ]
-    )
-    (lib.mkRenamedOptionModule
-      [ "programs" "river" "extraPackages" ]
-      [ "programs" "river-classic" "extraPackages" ]
-    )
-  ];
-
-  config = lib.mkIf cfg.enable (
-    lib.mkMerge [
-      {
-        environment.systemPackages = lib.optional (cfg.package != null) cfg.package ++ cfg.extraPackages;
-
-        # To make a river session available if a display manager like SDDM is enabled:
-        services.displayManager.sessionPackages = lib.optional (cfg.package != null) cfg.package;
-
-        # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1050913
-        xdg.portal.config.river.default = lib.mkDefault [
-          "wlr"
-          "gtk"
-        ];
-      }
-
-      (import ./wayland-session.nix {
-        inherit lib pkgs;
-        enableXWayland = cfg.xwayland.enable;
-      })
-    ]
-  );
-
-  meta.maintainers = with lib.maintainers; [ GaetanLepage ];
-}
