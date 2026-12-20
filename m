From: =?utf-8?q?=C3=89ric_Gillet?= <e+github1690@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openterface: init module
Date: Sun, 20 Dec 2026 20:17:44 +0000
Message-ID: <605184.patch.0ec6123e89c9@nixpkgs.nixlore.dev>
In-Reply-To: <605184@nixpkgs.nixlore.dev>
References: <605184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605184/commits/0ec6123e89c969917d872d185ac0f9a5b658d20f
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/openterface.nix        | 25 +++++++++++++++++++
 3 files changed, 28 insertions(+)
 create mode 100644 nixos/modules/programs/openterface.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 1bb7f22e75ae..3c167f948b26 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -14,6 +14,8 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- [Openterface](https://openterface.com/), a KVM-over-USB gadget companion application. Available as [programs.openterface](#opt-programs.openterface.enable).
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3d8731749ef2..bd1ebcb4e941 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -309,6 +309,7 @@
   ./programs/onlyoffice.nix
   ./programs/opengamepadui.nix
   ./programs/openlogi.nix
+  ./programs/openterface.nix
   ./programs/openvpn3.nix
   ./programs/partition-manager.nix
   ./programs/passless.nix
diff --git a/nixos/modules/programs/openterface.nix b/nixos/modules/programs/openterface.nix
new file mode 100644
index 000000000000..7289bad24c22
--- /dev/null
+++ b/nixos/modules/programs/openterface.nix
@@ -0,0 +1,25 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.openterface;
+in
+{
+  options.programs.openterface = {
+    enable = lib.mkEnableOption ''
+      Openterface Mini-KVM companion app.
+      Users need 'dialout', 'uucp' and 'video' group membership for serial port and video access.
+    '';
+
+    package = lib.mkPackageOption pkgs "openterface-qt" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.udev.packages = [ cfg.package ];
+  };
+}
