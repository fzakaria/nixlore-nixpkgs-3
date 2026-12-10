From: "EvilBoi123" <muhammadalif3003@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modules/jay: init modules
Date: Thu, 10 Dec 2026 05:23:40 +0000
Message-ID: <600167.patch.f22425f4a542@nixpkgs.nixlore.dev>
In-Reply-To: <600167@nixpkgs.nixlore.dev>
References: <600167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600167/commits/f22425f4a5426d01a327be72754fae4d87ec9775
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210052340.Ijqbx2vEL72mq5w4TEUMNdXkjUqPxn1-g8Vi1DTRgfE@z>

---
 .../manual/release-notes/rl-2705.section.md   |  9 ++++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/wayland/jay.nix        | 48 +++++++++++++++++++
 3 files changed, 58 insertions(+)
 create mode 100644 nixos/modules/programs/wayland/jay.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index c539522c523e..43271f964e4f 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -12,6 +12,15 @@
 
 - Create the first release note entry in this section!
 
+- [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
+
+- [Jay](https://github.com/mahkoh/jay), a tiling Wayland compositor. Available as [programs.jay](#opt-programs.jay.enable).
+
+- [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
+
+- [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
+>>>>>>> Stashed changes
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 60de0e6262b4..37f50b46e0b2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -374,6 +374,7 @@
   ./programs/wayland/hyprland.nix
   ./programs/wayland/hyprlock.nix
   ./programs/wayland/ironbar.nix
+  ./programs/wayland/jay.nix
   ./programs/wayland/kanshi.nix
   ./programs/wayland/labwc.nix
   ./programs/wayland/mango.nix
diff --git a/nixos/modules/programs/wayland/jay.nix b/nixos/modules/programs/wayland/jay.nix
new file mode 100644
index 000000000000..cacdc181af4c
--- /dev/null
+++ b/nixos/modules/programs/wayland/jay.nix
@@ -0,0 +1,48 @@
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
+
+      (import ./wayland-session.nix {
+        inherit lib pkgs;
+        enableWlrPortal = false;
+        enableXWayland = true;
+      })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [
+    evilboi123
+    uku
+  ];
+}
