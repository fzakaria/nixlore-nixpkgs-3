From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dux-files: stop enabling polkit and pkexec by default
Date: Sat, 19 Dec 2026 19:38:33 +0000
Message-ID: <604767.patch.94e1d59dc30a@nixpkgs.nixlore.dev>
In-Reply-To: <604767@nixpkgs.nixlore.dev>
References: <604767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604767/commits/94e1d59dc30aa00f7f30c572ef930bf1af76ab78
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/dux-files.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/nixos/modules/programs/dux-files.nix b/nixos/modules/programs/dux-files.nix
index 31d26679c3f3..01f01f91b71e 100644
--- a/nixos/modules/programs/dux-files.nix
+++ b/nixos/modules/programs/dux-files.nix
@@ -10,12 +10,7 @@ let
 in
 {
   options.programs.dux-files = {
-    enable = lib.mkEnableOption ''
-      Dux Files, a standalone file manager for Wayland.
-
-      By default, the module enables Polkit and the setuid `pkexec` wrapper
-      to perform file operations as an administrator.
-      Set {option}`security.polkit.enablePkexecWrapper` to `false` to disable the wrapper'';
+    enable = lib.mkEnableOption "Dux Files, a standalone file manager for Wayland";
 
     package = lib.mkPackageOption pkgs "dux-files" { };
 
@@ -57,11 +52,6 @@ in
     environment.systemPackages = [ cfg.package ];
     services.dbus.packages = [ cfg.package ];
 
-    security.polkit = {
-      enable = lib.mkDefault true;
-      enablePkexecWrapper = lib.mkDefault true;
-    };
-
     systemd.packages = lib.mkIf cfg.systemd.enable [ cfg.package ];
 
     systemd.user.services.dfiles = lib.mkIf cfg.systemd.enable {
