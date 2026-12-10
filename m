From: "EvilBoi123" <muhammadalif3003@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/jay: init modules
Date: Thu, 10 Dec 2026 05:23:40 +0000
Message-ID: <600167.patch.39829eeabfd5@nixpkgs.nixlore.dev>
In-Reply-To: <600167@nixpkgs.nixlore.dev>
References: <600167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600167/commits/39829eeabfd5796b6d3b96acacb9757a427ff6bb
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  8 ++++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/wayland/jay.nix        | 42 +++++++++++++++++++
 3 files changed, 51 insertions(+)
 create mode 100644 nixos/modules/programs/wayland/jay.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 03a4254d5017..8c84cc858365 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -24,6 +24,14 @@
 
 - [makima](https://github.com/cyber-sushi/makima), a daemon to remap keyboards, mice, controllers and tablets. Available as [services.makima](#opt-services.makima.enable).
 
+- [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
+
+- [Jay](https://github.com/mahkoh/jay), a tiling Wayland compositor. Available as [programs.jay](#opt-programs.jay.enable).
+
+- [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
+
+- [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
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
index 000000000000..3cc5570a4dd1
--- /dev/null
+++ b/nixos/modules/programs/wayland/jay.nix
@@ -0,0 +1,42 @@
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
+          defaultSession = lib.mkDefault "jay";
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
