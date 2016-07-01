From: "Parnell Springmeyer" <parnell@digitalmentat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/78] I'm clearly very tired
Date: Fri, 01 Jul 2016 19:36:39 +0000
Message-ID: <16654.patch.cfe4351c33bd@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654/commits/cfe4351c33bd23e7007179d6c75299919a873210
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 713e15322c71..711e4c55c7d5 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -472,9 +472,6 @@ in
       ++ optionals config.security.pam.enableU2F [ pkgs.pam_u2f ]
       ++ optionals config.security.pam.enableEcryptfs [ pkgs.ecryptfs ];
 
-    security.wrapperssetuidPrograms =
-      optionals config.security.pam.enableEcryptfs [ "mount.ecryptfs_private" "umount.ecryptfs_private" ];
-
     security.wrappers = {
       unix_chkpwd = {
         source = "${pkgs.pam}/sbin/unix_chkpwd.orig";
