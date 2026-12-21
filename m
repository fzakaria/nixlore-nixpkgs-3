From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/clampazzo: init
Date: Mon, 21 Dec 2026 02:28:45 +0000
Message-ID: <605319.patch.7965cedbeaee@nixpkgs.nixlore.dev>
In-Reply-To: <605319@nixpkgs.nixlore.dev>
References: <605319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605319/commits/7965cedbeaeefefc9e25576da9a2482a67302c5b
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  3 ++
 nixos/modules/services/desktops/clampazzo.nix | 39 +++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 nixos/modules/services/desktops/clampazzo.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 1bb7f22e75ae..bd72d951f4b9 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -14,6 +14,9 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- [Clampazzo](https://gitlab.nura.eco/nura/clampazzo), a user daemon that tries to increase the responsiveness of the
+compositor, shell, and whichever app currently has focus by adjusting their `cpu.uclamp.min`.
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
diff --git a/nixos/modules/services/desktops/clampazzo.nix b/nixos/modules/services/desktops/clampazzo.nix
new file mode 100644
index 000000000000..3a0dec96dacc
--- /dev/null
+++ b/nixos/modules/services/desktops/clampazzo.nix
@@ -0,0 +1,39 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.clampazzo;
+in
+{
+  options = {
+    services.clampazzo = {
+      enable = lib.mkEnableOption "clampazzo, a user daemon that boosts desktop performance by raising the minimum utilization clamp of supported compositors, shells and its currently focused application.";
+
+      package = lib.mkPackageOption pkgs "clampazzo" { };
+
+      uclampMin = lib.mkOption {
+        description = "The value of `CLAMPAZZO_UCLAMP_MIN`. Optinal value depends on the CPU.";
+        type = lib.types.ints.between 0 1024;
+        default = 800;
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    services.dbus.packages = [ cfg.package ];
+
+    systemd.packages = [ cfg.package ];
+
+    systemd.user.services.clampazzo = {
+      wantedBy = [ "graphical-session.target" ];
+      environment.CLAMPAZZO_UCLAMP_MIN = cfg.uclampMin;
+    };
+  };
+
+  meta.maintainers = pkgs.clampazzo.meta.maintainers;
+}
