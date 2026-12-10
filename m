From: "EvilBoi123" <muhammadalif3003@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/jay: init modules
Date: Thu, 10 Dec 2026 05:23:40 +0000
Message-ID: <600167.patch.7952ee49f3a3@nixpkgs.nixlore.dev>
In-Reply-To: <600167@nixpkgs.nixlore.dev>
References: <600167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600167/commits/7952ee49f3a3fd97ee0ec5e42f5e4766dcb5067d
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/wayland/jay.nix        | 41 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/jay.nix                           | 26 ++++++++++++
 5 files changed, 71 insertions(+)
 create mode 100644 nixos/modules/programs/wayland/jay.nix
 create mode 100644 nixos/tests/jay.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 03a4254d5017..d79f6b4121c1 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -22,6 +22,8 @@
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
+- [Jay](https://github.com/mahkoh/jay), a tiling Wayland compositor. Available as [programs.jay](#opt-programs.jay.enable).
+
 - [makima](https://github.com/cyber-sushi/makima), a daemon to remap keyboards, mice, controllers and tablets. Available as [services.makima](#opt-services.makima.enable).
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9aa75d68218f..f55e1ceafdcf 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -375,6 +375,7 @@
   ./programs/wayland/hyprland.nix
   ./programs/wayland/hyprlock.nix
   ./programs/wayland/ironbar.nix
+  ./programs/wayland/jay.nix
   ./programs/wayland/kanshi.nix
   ./programs/wayland/labwc.nix
   ./programs/wayland/mango.nix
diff --git a/nixos/modules/programs/wayland/jay.nix b/nixos/modules/programs/wayland/jay.nix
new file mode 100644
index 000000000000..1db94a08b641
--- /dev/null
+++ b/nixos/modules/programs/wayland/jay.nix
@@ -0,0 +1,41 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.jay;
+in
+{
+  options.programs.jay = {
+    enable = lib.mkEnableOption "Jay, a Wayland compositor";
+
+    package = lib.mkPackageOption pkgs "jay" { };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [
+          cfg.package
+        ];
+
+        services.displayManager = {
+          sessionPackages = [ cfg.package ];
+        };
+
+        xdg.portal = {
+          enable = lib.mkDefault true;
+          extraPortals = [ cfg.package ];
+          configPackages = [ cfg.package ];
+        };
+      }
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [
+    evilboi123
+    uku3lig
+  ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d428fc904590..5bd678b7b5c0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -939,6 +939,7 @@ in
   isolate = runTest ./isolate.nix;
   isso = runTest ./isso.nix;
   jackett = runTest ./jackett.nix;
+  jay = runTest ./jay.nix;
   jellyfin = runTest ./jellyfin.nix;
   jellystat = runTest ./jellystat.nix;
   jenkins = runTest ./jenkins.nix;
diff --git a/nixos/tests/jay.nix b/nixos/tests/jay.nix
new file mode 100644
index 000000000000..c91956b486f4
--- /dev/null
+++ b/nixos/tests/jay.nix
@@ -0,0 +1,26 @@
+{ lib, ... }:
+{
+  name = "jay";
+  meta.maintainers = with lib.maintainers; [
+    evilboi123
+    uku3lig
+  ];
+
+  nodes.machine = {
+    imports = [ ../modules/profiles/minimal.nix ];
+    programs.jay.enable = true;
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      sessions = nodes.machine.services.displayManager.sessionPackages;
+    in
+    ''
+      machine.wait_for_unit("multi-user.target")
+      machine.succeed("test -x /run/current-system/sw/bin/jay")
+      machine.succeed("test -f ${builtins.head sessions}/share/wayland-sessions/jay.desktop")
+      machine.succeed("test -f /run/current-system/sw/share/xdg-desktop-portal/jay-portals.conf")
+      machine.succeed("test -f /run/current-system/sw/share/xdg-desktop-portal/portals/jay.portal")
+    '';
+}
