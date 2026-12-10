From: "EvilBoi123" <muhammadalif3003@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jay: init modules and myself as maintainers list
Date: Thu, 10 Dec 2026 05:23:39 +0000
Message-ID: <600167.patch.972159966a11@nixpkgs.nixlore.dev>
In-Reply-To: <600167@nixpkgs.nixlore.dev>
References: <600167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600167/commits/972159966a11bed46407e09726c6f8ca0c15a0af
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../manual/release-notes/rl-2705.section.md   |  3 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/wayland/jay.nix        | 47 +++++++++++++++++++
 4 files changed, 57 insertions(+)
 create mode 100644 nixos/modules/programs/wayland/jay.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 99f8a922ea91..f233ad6fbf8f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9235,6 +9235,12 @@
     githubId = 159288204;
     name = "evey";
   };
+  evilboi123 = {
+    name = "Alif Husaini";
+    github = "EvilBoi123";
+    githubId = 102599991;
+    email = "muhammadalif3003@gmail.com";
+  };
   evilbulgarian = {
     email = "vladi@aresgate.net";
     github = "evilbulgarian";
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..37c617057962 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -10,8 +10,11 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- [Jay](https://github.com/mahkoh/jay), a tiling Wayland compositor. Available as [programs.jay](#opt-programs.jay.enable).
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8640bb985aac..a5ba1158d4b2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -376,6 +376,7 @@
   ./programs/wayland/hyprland.nix
   ./programs/wayland/hyprlock.nix
   ./programs/wayland/ironbar.nix
+  ./programs/wayland/jay.nix
   ./programs/wayland/kanshi.nix
   ./programs/wayland/labwc.nix
   ./programs/wayland/mango.nix
diff --git a/nixos/modules/programs/wayland/jay.nix b/nixos/modules/programs/wayland/jay.nix
new file mode 100644
index 000000000000..2b286cea3471
--- /dev/null
+++ b/nixos/modules/programs/wayland/jay.nix
@@ -0,0 +1,47 @@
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
+  ];
+}
