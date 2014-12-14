From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] if users.mutableUsers is false, require root password to be set
Date: Sun, 14 Dec 2014 12:51:34 +0000
Message-ID: <5329.patch.b87624fc8f1a@nixpkgs.nixlore.dev>
In-Reply-To: <5329@nixpkgs.nixlore.dev>
References: <5329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5329/commits/b87624fc8f1ac8952bd477fccdc8a46c798ee2bb
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix          | 6 ++++++
 nixos/modules/installer/tools/nixos-install.sh | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 256c5888cb94..b0a35431ddbd 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -504,6 +504,12 @@ in {
       { assertion = !cfg.enforceIdUniqueness || (uidsAreUnique && gidsAreUnique);
         message = "UIDs and GIDs must be unique!";
       }
+      { assertion = cfg.mutableUsers ||
+                   (cfg.extraUsers.root.hashedPassword != "!") ||
+                   (cfg.extraUsers.root.password != null) ||
+                   (cfg.extraUsers.root.passwordFile != null);
+        message = "if users.mutableUsers is false, users.extraUsers.root requires hashedPassword/password/passwordFile to be set";
+      }
     ];
 
   };
diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index a7333fbd541d..4d3b4c0aba08 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -249,8 +249,8 @@ NIXOS_INSTALL_GRUB=1 chroot $mountPoint \
 chroot $mountPoint /nix/var/nix/profiles/system/activate
 
 
-# Ask the user to set a root password.
-if [ -t 0 ] ; then
+# Ask the user to set a root password if it's not set already
+if grep -q '^root:!' $mountPoint/etc/shadow && [ -t 0 ] ; then
     echo "setting root password..."
     chroot $mountPoint /var/setuid-wrappers/passwd
 fi
