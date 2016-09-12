From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] pam_mount module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:06 +0000
Message-ID: <18526.patch.b7d8fdab001b@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/b7d8fdab001bb75874983fd3004039709ef3ae8d
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam_mount.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/security/pam_mount.nix b/nixos/modules/security/pam_mount.nix
index a5299728348d..fcc0726859fc 100644
--- a/nixos/modules/security/pam_mount.nix
+++ b/nixos/modules/security/pam_mount.nix
@@ -12,13 +12,7 @@ in
   options = {
 
     security.pam.mount = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Enable PAM mount system to mount fileystems on user login.
-        '';
-      };
+      enable = mkEnableOption "PAM mount system to mount fileystems on user login";
 
       extraVolumes = mkOption {
         type = types.listOf types.str;
