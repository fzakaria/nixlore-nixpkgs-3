From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] nixos/dux-files: enable pkexec for administrative file operations
Date: Fri, 18 Dec 2026 12:37:07 +0000
Message-ID: <604193.patch.c26823a27249@nixpkgs.nixlore.dev>
In-Reply-To: <604193@nixpkgs.nixlore.dev>
References: <604193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604193/commits/c26823a272492b9bfb703a32be7ae023ef27e4bb
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/dux-files.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/dux-files.nix b/nixos/modules/programs/dux-files.nix
index 714fb77c1b86..31d26679c3f3 100644
--- a/nixos/modules/programs/dux-files.nix
+++ b/nixos/modules/programs/dux-files.nix
@@ -10,7 +10,12 @@ let
 in
 {
   options.programs.dux-files = {
-    enable = lib.mkEnableOption "Dux Files, a standalone file manager for Wayland";
+    enable = lib.mkEnableOption ''
+      Dux Files, a standalone file manager for Wayland.
+
+      By default, the module enables Polkit and the setuid `pkexec` wrapper
+      to perform file operations as an administrator.
+      Set {option}`security.polkit.enablePkexecWrapper` to `false` to disable the wrapper'';
 
     package = lib.mkPackageOption pkgs "dux-files" { };
 
@@ -51,7 +56,11 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     services.dbus.packages = [ cfg.package ];
-    security.polkit.enable = lib.mkDefault true;
+
+    security.polkit = {
+      enable = lib.mkDefault true;
+      enablePkexecWrapper = lib.mkDefault true;
+    };
 
     systemd.packages = lib.mkIf cfg.systemd.enable [ cfg.package ];
 
