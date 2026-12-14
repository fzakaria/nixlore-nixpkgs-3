From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos:/river: init module
Date: Mon, 14 Dec 2026 04:57:53 +0000
Message-ID: <602184.patch.183ae891e22e@nixpkgs.nixlore.dev>
In-Reply-To: <602184@nixpkgs.nixlore.dev>
References: <602184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602184/commits/183ae891e22e3467992a7bbbe1522b2f890fe010
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/river.nix | 83 ++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 nixos/modules/programs/wayland/river.nix

diff --git a/nixos/modules/programs/wayland/river.nix b/nixos/modules/programs/wayland/river.nix
new file mode 100644
index 000000000000..26cb71c72bd9
--- /dev/null
+++ b/nixos/modules/programs/wayland/river.nix
@@ -0,0 +1,83 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.river;
+
+  # TODO: iirc river has its own config for launching the window manager. Maybe explore using that instead...?
+
+  riverInit = pkgs.writeShellScript "river-init" ''
+    # Inside this script we have already setup our wayland environment
+    # ie: WAYLAND_DISPLAY = 1
+
+    # Updates the activation environment with the system variables that
+    # were presumably set by river
+    # https://dbus.freedesktop.org/doc/dbus-update-activation-environment.1.html
+    ${lib.getExe' pkgs.dbus "dbus-update-activation-environment"} --systemd \
+      WAYLAND_DISPLAY XDG_CURRENT_DESKTOP
+
+    exec ${lib.getExe cfg.windowManager}
+  '';
+
+  riverSession =
+    pkgs.writeTextFile {
+      name = "river-session";
+      destination = "/share/wayland-sessions/river.desktop";
+      text = ''
+        [Desktop Entry]
+        Name=River
+        Comment=Non-monolithic Wayland compositor
+        Exec=${lib.getExe cfg.package} -c ${riverInit}
+        Type=Application
+        DesktopNames=river
+      '';
+    }
+    // {
+      providedSessions = [ "river" ];
+    };
+in
+{
+  options.programs.river = {
+    enable = lib.mkEnableOption "River, a non-monolithic Wayland compositor";
+
+    package = lib.mkPackageOption pkgs "river" { };
+
+    # TODO: verify an error is raised if no window manager is provided
+    windowManager = lib.mkOption {
+      type = lib.types.package;
+      example = lib.literalExpression "pkgs.rill";
+      description = ''
+        Window manager to launch alongside River.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [
+          cfg.package
+          cfg.windowManager
+        ];
+
+        services.displayManager.sessionPackages = [ riverSession ];
+
+        xdg.portal.config.river = {
+          default = lib.mkDefault [ "gtk" ];
+          "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
+          "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
+        };
+      }
+
+      (import ./wayland-session.nix {
+        inherit lib pkgs;
+      })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [ evanwporter ];
+}
