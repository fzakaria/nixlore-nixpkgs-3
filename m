From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vbox module: add option to run hook when creating a image
Date: Mon, 22 Jun 2015 16:37:31 +0000
Message-ID: <8462.patch.e48918b91356@nixpkgs.nixlore.dev>
In-Reply-To: <8462@nixpkgs.nixlore.dev>
References: <8462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8462/commits/e48918b91356a877203c8477426524824e55d5e0
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/virtualbox-image.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
index 8232f6e50dfc..a1093386783f 100644
--- a/nixos/modules/virtualisation/virtualbox-image.nix
+++ b/nixos/modules/virtualisation/virtualbox-image.nix
@@ -18,6 +18,15 @@ in {
           a format the qemu-img command accepts.
         '';
       };
+      baseImagePreUnmountHook = mkOption {
+        type = types.lines;
+        default = "";
+        description = ''
+          Run commands after generating the GRUB menu and before unmounting
+          /mnt/{proc,dev,sys,}. This can be used to provide additional files in
+          the created image.
+        '';
+      };
     };
   };
 
@@ -92,7 +101,9 @@ in {
             # Generate the GRUB menu.
             ln -s vda /dev/sda
             chroot /mnt ${config.system.build.toplevel}/bin/switch-to-configuration boot
-  
+            
+            ${config.virtualbox.baseImagePreUnmountHook}
+
             umount /mnt/proc /mnt/dev /mnt/sys
             umount /mnt
           ''
