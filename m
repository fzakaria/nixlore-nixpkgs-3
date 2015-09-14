From: "Bryan Gardiner" <bog@khumba.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: make mount, umount setuid to enable fstab user/users mount options
Date: Mon, 14 Sep 2015 03:06:37 +0000
Message-ID: <9849.patch.77f8e056f11b@nixpkgs.nixlore.dev>
In-Reply-To: <9849@nixpkgs.nixlore.dev>
References: <9849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9849/commits/77f8e056f11bcbc0453d9843b24d1896b7ae4bd2
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #9848.
---
 nixos/modules/security/setuid-wrappers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/setuid-wrappers.nix b/nixos/modules/security/setuid-wrappers.nix
index 2a289dc402ce..e36811f7d2a1 100644
--- a/nixos/modules/security/setuid-wrappers.nix
+++ b/nixos/modules/security/setuid-wrappers.nix
@@ -76,7 +76,7 @@ in
 
   config = {
 
-    security.setuidPrograms = [ "fusermount" ];
+    security.setuidPrograms = [ "fusermount" "mount" "umount" ];
 
     system.activationScripts.setuid =
       let
