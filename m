From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos:/river: init
Date: Mon, 14 Dec 2026 04:57:53 +0000
Message-ID: <602184.patch.dd349ecb269a@nixpkgs.nixlore.dev>
In-Reply-To: <602184@nixpkgs.nixlore.dev>
References: <602184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602184/commits/dd349ecb269a1aa679e228d518c532e86524cf7d
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214045753.zbcAKDYmmx2dys31KhFefoU3SBgGEeszpkRS3Gc24vs@z>

Co-authored-by: Yiyu Zhou <yiyu@yiyuzhou.io>
---
 doc/release-notes/rl-2705.section.md     |  4 ++
 nixos/modules/module-list.nix            |  1 +
 nixos/modules/programs/wayland/river.nix | 84 ++++++++++++++++++++++++
 3 files changed, 89 insertions(+)
 create mode 100644 nixos/modules/programs/wayland/river.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 7e52b8e94f50..f114cffe50e3 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -79,6 +79,8 @@
 
 - `zoom-us`'s `*XdgDesktopPortalSupport` arguments are deprecated in favor of `targetPkgs`.
 
+- [river](https://isaacfreund.com/software/river/), a non-monolithic Wayland compositor.  Unlike other Wayland compositors, river does not combine the compositor and window manager into one program.  Instead, users can choose any window manager implementing the [river-window-management-v1](https://isaacfreund.com/docs/wayland/river-window-management-v1) protocol.  Available as [programs.river](#opt-programs.river.enable).
+
 - `opsdroid`'s optional dependencies for connectors, databases and parsers have been moved to `optional-dependencies`
 
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
@@ -91,6 +93,8 @@
 
 - `lib.getExe drv` no longer falls back to `drv.pname` when `drv.meta.mainProgram` is unset, `mainProgram` is now required.
 
+- `programs.river` no longer refers to river-classic, which was renamed to [`programs.river-classic`](#opt-programs.river-classic.enable) in NixOS 25.11.  It now configures river 0.4 and later, which needs a separate window manager such as kwm, and the default of [`programs.river.extraPackages`](#opt-programs.river.extraPackages) is now empty.  If you still use `programs.river` for river 0.3, switch to `programs.river-classic`.
+
 ### Deprecations {#sec-nixpkgs-release-27.05-lib-deprecations}
 
 - Create the first release note entry in this section!
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9dba63573915..59c3090ebb4e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -384,6 +384,7 @@
   ./programs/wayland/noctalia.nix
   ./programs/wayland/pinnacle.nix
   ./programs/wayland/river-classic.nix
+  ./programs/wayland/river.nix
   ./programs/wayland/sway.nix
   ./programs/wayland/umbriel.nix
   ./programs/wayland/uwsm.nix
diff --git a/nixos/modules/programs/wayland/river.nix b/nixos/modules/programs/wayland/river.nix
new file mode 100644
index 000000000000..796c34c7b26c
--- /dev/null
+++ b/nixos/modules/programs/wayland/river.nix
@@ -0,0 +1,84 @@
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
+        Name=${lib.getName cfg.windowManager}
+        Comment=River Wayland compositor
+        Exec=${lib.getExe cfg.package} -c ${riverInit}
+        Type=Application
+        DesktopNames=river
+        DesktopNames=${lib.getName cfg.windowManager}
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
