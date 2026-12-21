From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/driftwm: init
Date: Mon, 21 Dec 2026 11:30:51 +0000
Message-ID: <605456.patch.f780a77b435b@nixpkgs.nixlore.dev>
In-Reply-To: <605456@nixpkgs.nixlore.dev>
References: <605456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605456/commits/f780a77b435b5474a1600816e14a3a199ed50977
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/wayland/driftwm.nix    | 61 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/driftwm.nix                       | 51 ++++++++++++++++
 pkgs/by-name/dr/driftwm/package.nix           |  2 +
 6 files changed, 118 insertions(+)
 create mode 100644 nixos/modules/programs/wayland/driftwm.nix
 create mode 100644 nixos/tests/driftwm.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3d4ebebccdc4..71bf8e2f1856 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -46,6 +46,8 @@
 
 - [compsize](https://github.com/kilobyte/compsize), setcap wrapper for `compsize` package, a cli utility to to inspect compression type/ratio on BTRFS filesystems. Available as [programs.compsize](#opt-programs.compsize.enable)
 
+- [driftwm](https://github.com/malbiruk/driftwm), a trackpad-first infinite canvas Wayland compositor. Available as [programs.driftwm](#opt-programs.driftwm.enable).
+
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
 - [Zerobyte](https://github.com/nicotsx/zerobyte), backup automation for self-hosters built on top of restic, with a web interface to schedule, manage and monitor encrypted backups. Available as [services.zerobyte](#opt-services.zerobyte.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 06dafe409f6b..fcb9c92c882e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -363,6 +363,7 @@
   ./programs/vivid.nix
   ./programs/vscode.nix
   ./programs/wavemon.nix
+  ./programs/wayland/driftwm.nix
   ./programs/wayland/dux-shell.nix
   ./programs/wayland/dwl.nix
   ./programs/wayland/gtklock.nix
diff --git a/nixos/modules/programs/wayland/driftwm.nix b/nixos/modules/programs/wayland/driftwm.nix
new file mode 100644
index 000000000000..5e17f9d01b9c
--- /dev/null
+++ b/nixos/modules/programs/wayland/driftwm.nix
@@ -0,0 +1,61 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.driftwm;
+in
+{
+  options.programs.driftwm = {
+    enable = lib.mkEnableOption "driftwm, a trackpad-first infinite canvas Wayland compositor";
+
+    package = lib.mkPackageOption pkgs "driftwm" { };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment = {
+          systemPackages = [
+            cfg.package
+          ]
+          # driftwm runs X11 clients through xwayland-satellite when it is in PATH
+          ++ lib.optional config.programs.xwayland.enable pkgs.xwayland-satellite;
+
+          # Bundled wallpaper shaders referenced by path in config.toml
+          pathsToLink = [ "/share/driftwm" ];
+
+          # Upstream documents copying the reference config from /etc
+          etc."driftwm/config.reference.toml".source = "${cfg.package}/etc/driftwm/config.reference.toml";
+        };
+
+        services = {
+          displayManager.sessionPackages = [ cfg.package ];
+
+          # Secret portal backend chosen in driftwm-portals.conf
+          gnome.gnome-keyring.enable = lib.mkDefault true;
+        };
+
+        systemd.packages = [ cfg.package ];
+
+        systemd.user.services.driftwm = {
+          # Restarting the compositor would end the graphical session
+          restartIfChanged = false;
+          # Keep the PATH that driftwm-session imports into the user manager
+          enableDefaultPath = false;
+        };
+
+        xdg.portal = {
+          enable = lib.mkDefault true;
+          configPackages = lib.mkDefault [ cfg.package ];
+        };
+      }
+
+      (import ./wayland-session.nix { inherit lib pkgs; })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [ yiyu ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 38c82878339c..5357e4e9bf93 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -580,6 +580,7 @@ in
   drawterm = discoverTests (import ./drawterm.nix);
   drbd = runTest ./drbd.nix;
   drbd-driver = runTest ./drbd-driver.nix;
+  driftwm = runTest ./driftwm.nix;
   druid = handleTestOn [ "x86_64-linux" ] ./druid { };
   drupal = runTest ./drupal.nix;
   dublin-traceroute = runTest ./dublin-traceroute.nix;
diff --git a/nixos/tests/driftwm.nix b/nixos/tests/driftwm.nix
new file mode 100644
index 000000000000..f84b733ca834
--- /dev/null
+++ b/nixos/tests/driftwm.nix
@@ -0,0 +1,51 @@
+{ lib, ... }:
+{
+  name = "driftwm";
+  meta.maintainers = with lib.maintainers; [ yiyu ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      imports = [
+        ./common/auto.nix
+        ./common/user-account.nix
+      ];
+
+      test-support.displayManager.auto = {
+        enable = true;
+        user = "alice";
+      };
+
+      services.xserver.enable = true;
+      services.displayManager.defaultSession = "driftwm";
+
+      programs.driftwm.enable = true;
+
+      environment.systemPackages = [
+        pkgs.wayland-utils
+        pkgs.xdpyinfo
+      ];
+
+      virtualisation.memorySize = 2048;
+    };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("driftwm session starts"):
+        machine.wait_for_unit("driftwm.service", "alice")
+        machine.wait_for_file("/run/user/1000/wayland-1")
+
+    with subtest("Wayland clients can connect"):
+        machine.succeed("su - alice -c 'WAYLAND_DISPLAY=/run/user/1000/wayland-1 wayland-info' >&2")
+        machine.screenshot("driftwm")
+
+    with subtest("X11 clients can connect through xwayland-satellite"):
+        display = machine.wait_until_succeeds(
+            "su - alice -c 'XDG_RUNTIME_DIR=/run/user/1000 systemctl --user show-environment'"
+            + " | grep -Po '^DISPLAY=\\K.*'",
+            timeout=60,
+        ).strip()
+        machine.succeed(f"su - alice -c 'DISPLAY={display} xdpyinfo' >&2")
+  '';
+}
diff --git a/pkgs/by-name/dr/driftwm/package.nix b/pkgs/by-name/dr/driftwm/package.nix
index bde3621449f3..056040f8df98 100644
--- a/pkgs/by-name/dr/driftwm/package.nix
+++ b/pkgs/by-name/dr/driftwm/package.nix
@@ -14,6 +14,7 @@
   libxkbcommon,
   libxrandr,
   nix-update-script,
+  nixosTests,
   pkg-config,
   rustPlatform,
   seatd,
@@ -100,6 +101,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     providedSessions = [ "driftwm" ];
+    tests = { inherit (nixosTests) driftwm; };
     updateScript = nix-update-script { };
   };
 
