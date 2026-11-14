From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/septabee: init
Date: Sat, 14 Nov 2026 18:12:06 +0000
Message-ID: <588293.patch.56d4d0b96118@nixpkgs.nixlore.dev>
In-Reply-To: <588293@nixpkgs.nixlore.dev>
References: <588293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588293/commits/56d4d0b961188cae1d99908aaef15dfdbb90edb7
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix       |  1 +
 nixos/modules/programs/septabee.nix | 30 +++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 nixos/modules/programs/septabee.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f94da27e010a..fd4e91010e4a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -333,6 +333,7 @@
   ./programs/screen.nix
   ./programs/seahorse.nix
   ./programs/sedutil.nix
+  ./programs/septabee.nix
   ./programs/shadow.nix
   ./programs/sharing.nix
   ./programs/singularity.nix
diff --git a/nixos/modules/programs/septabee.nix b/nixos/modules/programs/septabee.nix
new file mode 100644
index 000000000000..5baeec7ad48a
--- /dev/null
+++ b/nixos/modules/programs/septabee.nix
@@ -0,0 +1,30 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.septabee;
+in
+
+{
+  options = {
+    programs.septabee = {
+      enable = lib.mkEnableOption "SEPTABEE with proper capabilities for realtime threads";
+      package = lib.mkPackageOption pkgs "septabee" { };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    security.wrappers.septabee = {
+      owner = "root";
+      group = "root";
+      capabilities = "cap_sys_nice,cap_sys_resource+ep";
+      source = "${lib.getExe cfg.package}";
+    };
+  };
+}
