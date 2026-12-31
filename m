From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mission-center: init module
Date: Thu, 31 Dec 2026 02:12:37 +0000
Message-ID: <609683.patch.38b3b2711388@nixpkgs.nixlore.dev>
In-Reply-To: <609683@nixpkgs.nixlore.dev>
References: <609683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609683/commits/38b3b27113885b58327a3dbe347befb0ee831121
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/mission-center.nix     | 28 +++++++++++++++++++
 3 files changed, 31 insertions(+)
 create mode 100644 nixos/modules/programs/mission-center.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2e9df80a8153..825ee36d6135 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -22,6 +22,8 @@
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
+- [Mission Center](https://missioncenter.io), a system monitor for CPU, memory, disk, network and GPU usage. Available as [programs.mission-center](#opt-programs.mission-center.enable).
+
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
 
 - [Nightjar](https://rubylight.de/nightjar/), a game streaming client for Moonlight-compatible hosts. Available as [programs.nightjar](#opt-programs.nightjar.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c36cb3d74a38..5f3f11b9ce99 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -278,6 +278,7 @@
   ./programs/mininet.nix
   ./programs/minipro.nix
   ./programs/miriway.nix
+  ./programs/mission-center.nix
   ./programs/moonlight-qt.nix
   ./programs/mosh.nix
   ./programs/mouse-actions.nix
diff --git a/nixos/modules/programs/mission-center.nix b/nixos/modules/programs/mission-center.nix
new file mode 100644
index 000000000000..b371578b8cf8
--- /dev/null
+++ b/nixos/modules/programs/mission-center.nix
@@ -0,0 +1,28 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.mission-center;
+in
+{
+  options.programs.mission-center = {
+    enable = lib.mkEnableOption "Mission Center, with per-process network usage through nethogs";
+
+    package = lib.mkPackageOption pkgs "mission-center" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    security.wrappers.nethogs = {
+      owner = "root";
+      group = "root";
+      capabilities = "cap_net_admin,cap_net_raw,cap_dac_read_search,cap_sys_ptrace+ep";
+      source = lib.getExe pkgs.nethogs;
+    };
+  };
+}
