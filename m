From: "EvilBoi123" <muhammadalif3003@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jay: init modules and myself as maintainers list
Date: Thu, 10 Dec 2026 05:23:39 +0000
Message-ID: <600167.patch.6df15f5b1e1f@nixpkgs.nixlore.dev>
In-Reply-To: <600167@nixpkgs.nixlore.dev>
References: <600167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600167/commits/6df15f5b1e1f3c38748da2c1d882b9ff20a0ccd1
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  6 ++++
 nixos/modules/module-list.nix          |  1 +
 nixos/modules/programs/wayland/jay.nix | 47 ++++++++++++++++++++++++++
 3 files changed, 54 insertions(+)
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
