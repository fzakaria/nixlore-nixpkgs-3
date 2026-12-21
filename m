From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/clampazzo: init
Date: Mon, 21 Dec 2026 02:28:45 +0000
Message-ID: <605319.patch.06bc7aed71d0@nixpkgs.nixlore.dev>
In-Reply-To: <605319@nixpkgs.nixlore.dev>
References: <605319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605319/commits/06bc7aed71d0655a0ecb585ab9e20294d933e0c3
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/services/desktops/clampazzo.nix | 37 +++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 nixos/modules/services/desktops/clampazzo.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2e9df80a8153..4d9c1be82cf3 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -20,6 +20,8 @@
 
 - [Cleanuparr](https://github.com/Cleanuparr/Cleanuparr), a download queue cleaner for the *arr ecosystem. Available as [services.cleanuparr](#opt-services.cleanuparr.enable).
 
+- [Clampazzo](https://gitlab.nura.eco/nura/clampazzo), a user daemon that tries to increase the responsiveness of the compositor, shell, and whichever app currently has focus by adjusting their `cpu.uclamp.min`.
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
diff --git a/nixos/modules/services/desktops/clampazzo.nix b/nixos/modules/services/desktops/clampazzo.nix
new file mode 100644
index 000000000000..efea50d363f8
--- /dev/null
+++ b/nixos/modules/services/desktops/clampazzo.nix
@@ -0,0 +1,37 @@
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
