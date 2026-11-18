From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/matrix-nexus: init module
Date: Wed, 18 Nov 2026 05:53:51 +0000
Message-ID: <589765.patch.1010aaad37ff@nixpkgs.nixlore.dev>
In-Reply-To: <589765@nixpkgs.nixlore.dev>
References: <589765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589765/commits/1010aaad37ff78637ee72e42281853432a5358bd
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/matrix-nexus.nix       | 43 +++++++++++++++++++
 3 files changed, 46 insertions(+)
 create mode 100644 nixos/modules/programs/matrix-nexus.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 7fa59c511a97..53c2dec5fc43 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -20,6 +20,8 @@
 
 - [Cleanuparr](https://github.com/Cleanuparr/Cleanuparr), a download queue cleaner for the *arr ecosystem. Available as [services.cleanuparr](#opt-services.cleanuparr.enable).
 
+- [Nexus](https://nexus.federated.nexus), a  simple and user-friendly Matrix client built with Flutter and a Gomuks backend. Available as `programs.matrix-nexus`.
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 27a7e6fa98b7..483d1a5c65b2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -274,6 +274,7 @@
   ./programs/librepods.nix
   ./programs/lix.nix
   ./programs/localsend.nix
+  ./programs/matrix-nexus.nix
   ./programs/mdevctl.nix
   ./programs/mepo.nix
   ./programs/mininet.nix
diff --git a/nixos/modules/programs/matrix-nexus.nix b/nixos/modules/programs/matrix-nexus.nix
new file mode 100644
index 000000000000..62b8093c4804
--- /dev/null
+++ b/nixos/modules/programs/matrix-nexus.nix
@@ -0,0 +1,43 @@
+# based on upstream's nix packaging, which can be found here:
+# https://git.federated.nexus/Nexus/nexus/src/commit/d7006ebeb0aff18f6802bd30c81d87fae3099235/linux/nix/module.nix
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.matrix-nexus;
+in
+{
+  options.programs.matrix-nexus = {
+    enable = lib.mkEnableOption "Nexus, a simple and user-friendly Matrix client";
+    package = lib.mkPackageOption pkgs "matrix-nexus" { };
+
+    enableNotifications = lib.mkEnableOption "notifications support via UnifiedPush";
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [ cfg.package ];
+      }
+      (lib.mkIf cfg.enableNotifications {
+        environment.systemPackages = [
+          pkgs.kdePackages.kunifiedpush
+        ];
+
+        systemd.packages = [
+          pkgs.kdePackages.kunifiedpush
+        ];
+
+        services.dbus.packages = [
+          cfg.package
+        ];
+      })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [ logn ];
+}
