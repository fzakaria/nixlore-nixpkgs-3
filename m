From: "iceyio" <136171343+iceyio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/ryzen-power-manager: init
Date: Sat, 19 Dec 2026 20:00:52 +0000
Message-ID: <604779.patch.88edfc897ce8@nixpkgs.nixlore.dev>
In-Reply-To: <604779@nixpkgs.nixlore.dev>
References: <604779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604779/commits/88edfc897ce825b8aa95026b2640b5b6e561c42e
X-GitHub-Login: iceyio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/hardware/ryzen-power-manager.nix | 59 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/ryzen-power-manager.nix           | 35 +++++++++++
 5 files changed, 98 insertions(+)
 create mode 100644 nixos/modules/services/hardware/ryzen-power-manager.nix
 create mode 100644 nixos/tests/ryzen-power-manager.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 539e8d03d3c2..2e45b4858020 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -18,6 +18,8 @@
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
 
+- [ryzen-power-manager](https://github.com/iceyio/ryzen-power-manager), power limits, a tray and a settings window for AMD Ryzen mobile APUs, using ryzenadj. Available as [services.ryzen-power-manager](#opt-services.ryzen-power-manager.enable).
+
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 34952319ab8b..c5e7134e2914 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -751,6 +751,7 @@
   ./services/hardware/rasdaemon.nix
   ./services/hardware/ratbagd.nix
   ./services/hardware/rauc.nix
+  ./services/hardware/ryzen-power-manager.nix
   ./services/hardware/sane.nix
   ./services/hardware/sane_extra_backends/brscan4.nix
   ./services/hardware/sane_extra_backends/brscan5.nix
diff --git a/nixos/modules/services/hardware/ryzen-power-manager.nix b/nixos/modules/services/hardware/ryzen-power-manager.nix
new file mode 100644
index 000000000000..25c9d20f37eb
--- /dev/null
+++ b/nixos/modules/services/hardware/ryzen-power-manager.nix
@@ -0,0 +1,59 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.ryzen-power-manager;
+in
+{
+  options.services.ryzen-power-manager = {
+    enable = lib.mkEnableOption "ryzen-power-manager, power limits for AMD Ryzen mobile APUs";
+
+    package = lib.mkPackageOption pkgs "ryzen-power-manager" { };
+
+    iomemRelaxed = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Add `iomem=relaxed` to the kernel command line, so ryzenadj can reach
+        the SMU through {file}`/dev/mem`. Not needed with
+        [](#opt-hardware.cpu.amd.ryzen-smu.enable); kernel lockdown under
+        Secure Boot blocks it.
+      '';
+    };
+
+    tray.enable = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "Whether to start tdp-tray in every graphical session.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    systemd.packages = [ cfg.package ];
+    systemd.services.tdpd.wantedBy = [ "multi-user.target" ];
+    systemd.user.services.tdp-tray.wantedBy = lib.mkIf cfg.tray.enable [ "graphical-session.target" ];
+    environment.etc."xdg/autostart/tdp-tray.desktop" = lib.mkIf cfg.tray.enable {
+      source = "${cfg.package}/share/ryzen-power-manager/tdp-tray.desktop";
+    };
+
+    # Members may use tdpd's socket: users.users.<name>.extraGroups = [ "tdp" ];
+    users.groups.tdp = { };
+    security.polkit.enable = true;
+    boot.kernelParams = lib.mkIf cfg.iomemRelaxed [ "iomem=relaxed" ];
+
+    # tdp-gui saves the config through tdpctl, so it must be a writable file,
+    # not a link into the store; the default is copied once.
+    systemd.tmpfiles.rules = [
+      "d /etc/ryzen-power-manager 0755 root root -"
+      "C /etc/ryzen-power-manager/config.toml - - - - ${cfg.package}/share/ryzen-power-manager/config.toml"
+      "z /etc/ryzen-power-manager/config.toml 0644 root root -"
+    ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ iceyio ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 945eb45b44ae..a752dee832c8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1686,6 +1686,7 @@ in
   rustical = runTest ./web-apps/rustical.nix;
   rustls-libssl = runTest ./rustls-libssl.nix;
   rxe = runTest ./rxe.nix;
+  ryzen-power-manager = runTest ./ryzen-power-manager.nix;
   sabnzbd = runTest ./sabnzbd.nix;
   sabnzbd-module = runTest ./sabnzbd-module.nix;
   salt = runTest ./salt.nix;
diff --git a/nixos/tests/ryzen-power-manager.nix b/nixos/tests/ryzen-power-manager.nix
new file mode 100644
index 000000000000..c671ddfc236a
--- /dev/null
+++ b/nixos/tests/ryzen-power-manager.nix
@@ -0,0 +1,35 @@
+# QEMU's CPU is no Ryzen APU, so this checks the installation, not power limits.
+{ lib, ... }:
+{
+  name = "ryzen-power-manager";
+  meta.maintainers = with lib.maintainers; [ iceyio ];
+
+  nodes.machine = {
+    services.ryzen-power-manager = {
+      enable = true;
+      iomemRelaxed = true;
+    };
+    users.users.alice = {
+      isNormalUser = true;
+      extraGroups = [ "tdp" ];
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("tdpctl --version")
+    machine.succeed("test -f /etc/ryzen-power-manager/config.toml")
+    machine.succeed("test ! -L /etc/ryzen-power-manager/config.toml")
+    machine.succeed("test -w /etc/ryzen-power-manager/config.toml")
+    # The config only validates for an unsupported CPU when forced.
+    machine.succeed("sed 's/^force = false/force = true/' /etc/ryzen-power-manager/config.toml >/tmp/forced.toml")
+    machine.succeed("tdpctl check-config /tmp/forced.toml")
+    machine.succeed("grep -q iomem=relaxed /proc/cmdline")
+    machine.succeed("systemctl is-enabled tdpd.service")
+    machine.succeed("id -nG alice | grep -qw tdp")
+    machine.succeed("grep -q '/nix/store/.*/bin/tdpctl' /run/current-system/sw/share/polkit-1/actions/io.github.iceyio.ryzen-power-manager.policy")
+    machine.succeed("systemctl cat tdpd.service | grep -q '^ExecStart=/nix/store/.*/bin/tdpd$'")
+    machine.succeed("test -e /etc/xdg/autostart/tdp-tray.desktop")
+    machine.fail("tdpctl uninstall --yes")
+  '';
+}
