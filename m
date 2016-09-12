From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] oath module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:05 +0000
Message-ID: <18526.patch.1d65fbf5c34a@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/1d65fbf5c34a944c7a4a1b5e5f7611df886bde02
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/oath.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/security/oath.nix b/nixos/modules/security/oath.nix
index 20f3e2dd9f83..026868c3dc24 100644
--- a/nixos/modules/security/oath.nix
+++ b/nixos/modules/security/oath.nix
@@ -8,13 +8,7 @@ with lib;
   options = {
 
     security.pam.oath = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Enable the OATH (one-time password) PAM module.
-        '';
-      };
+      enable = mkEnableOption "the OATH (one-time password) PAM module";
 
       digits = mkOption {
         type = types.enum [ 6 7 8 ];
