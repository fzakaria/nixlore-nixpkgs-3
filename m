From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/hevel: init
Date: Mon, 21 Dec 2026 11:37:07 +0000
Message-ID: <605459.patch.89e4c0a7acd8@nixpkgs.nixlore.dev>
In-Reply-To: <605459@nixpkgs.nixlore.dev>
References: <605459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605459/commits/89e4c0a7acd80a72bc68e6d36694c0ed92719f27
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/wayland/hevel.nix      | 49 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/hevel.nix                         | 37 ++++++++++++++
 5 files changed, 90 insertions(+)
 create mode 100644 nixos/modules/programs/wayland/hevel.nix
 create mode 100644 nixos/tests/hevel.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 38d756c20f7d..de40e3e4f93f 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -59,6 +59,8 @@
   Enable session startup with [programs.dux-files.systemd.enable](#opt-programs.dux-files.systemd.enable).
   Register its file-chooser portal with [programs.dux-files.portal.enable](#opt-programs.dux-files.portal.enable).
 
+- [hevel](https://git.sr.ht/~dlm/hevel), a scrollable, floating window manager for Wayland. Available as [programs.hevel](#opt-programs.hevel.enable).
+
 - [openbao-agent](https://openbao.org/docs/agent-and-proxy/agent/), a client daemon that authenticates to OpenBao and renders secrets to files via templates. Available as [services.openbao-agent](#opt-services.openbao-agent.instances).
 
 - [bootvine](https://codeberg.org/wvhulle/bootvine), a boot animation that shows systemd jobs at boot and shutdown as a live dependency tree on the console, similar to nix-output-monitor. Available as [services.bootvine](#opt-services.bootvine.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2ab191f2b0d6..10a662596669 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -371,6 +371,7 @@
   ./programs/wayland/dux-shell.nix
   ./programs/wayland/dwl.nix
   ./programs/wayland/gtklock.nix
+  ./programs/wayland/hevel.nix
   ./programs/wayland/hyprland.nix
   ./programs/wayland/hyprlock.nix
   ./programs/wayland/ironbar.nix
diff --git a/nixos/modules/programs/wayland/hevel.nix b/nixos/modules/programs/wayland/hevel.nix
new file mode 100644
index 000000000000..66f36c55ac59
--- /dev/null
+++ b/nixos/modules/programs/wayland/hevel.nix
@@ -0,0 +1,49 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.hevel;
+in
+{
+  options.programs.hevel = {
+    enable = lib.mkEnableOption ''
+      hevel, a scrollable, floating window manager for Wayland.
+      Launch it by running {command}`swc-launch hevel` on a TTY'';
+
+    package = lib.mkPackageOption pkgs "hevel" {
+      example = ''
+        pkgs.hevel.override {
+          conf = ./config.h;
+        }
+      '';
+    };
+
+    swcPackage = lib.mkPackageOption pkgs "neuswc" {
+      extraDescription = ''
+        It provides {command}`swc-launch`, which opens the TTY and input
+        devices as root and then starts hevel without privileges.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    security.wrappers.swc-launch = {
+      setuid = true;
+      owner = "root";
+      group = "root";
+      source = lib.getExe' cfg.swcPackage "swc-launch";
+    };
+
+    hardware.graphics.enable = lib.mkDefault true;
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    ricardomaps
+    yiyu
+  ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1a5790fe9cd5..0f9001cb7911 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -860,6 +860,7 @@ in
   healthchecks = runTest ./web-apps/healthchecks.nix;
   hedgedoc = runTest ./hedgedoc.nix;
   herbstluftwm = runTest ./herbstluftwm.nix;
+  hevel = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./hevel.nix;
   # This test happens to work on x86_64-linux but not on other platforms.
   hibernate = handleTestOn [ "x86_64-linux" ] ./hibernate.nix { };
   hickory-dns = runTest ./hickory-dns.nix;
diff --git a/nixos/tests/hevel.nix b/nixos/tests/hevel.nix
new file mode 100644
index 000000000000..1e6f4c47173c
--- /dev/null
+++ b/nixos/tests/hevel.nix
@@ -0,0 +1,37 @@
+{ lib, ... }:
+{
+  name = "hevel";
+
+  meta.maintainers = with lib.maintainers; [
+    ricardomaps
+    yiyu
+  ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      imports = [ ./common/user-account.nix ];
+
+      services.getty.autologinUser = "alice";
+
+      programs.hevel.enable = true;
+
+      environment.systemPackages = [ pkgs.wayland-utils ];
+
+      virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_until_tty_matches("1", "alice@machine")
+
+    with subtest("hevel starts through swc-launch"):
+      machine.send_chars("swc-launch hevel 2> /tmp/hevel.log\n")
+      machine.wait_for_file("/run/user/1000/wayland-0")
+      machine.succeed("pgrep -u alice -x hevel")
+
+    with subtest("clients can connect"):
+      machine.succeed("su - alice -c 'XDG_RUNTIME_DIR=/run/user/1000 WAYLAND_DISPLAY=wayland-0 wayland-info' | grep wl_compositor")
+      machine.screenshot("hevel")
+  '';
+}
