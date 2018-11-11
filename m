From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert suffix changes
Date: Sun, 11 Nov 2018 18:14:38 +0000
Message-ID: <50239.patch.41556ec62621@nixpkgs.nixlore.dev>
In-Reply-To: <50239@nixpkgs.nixlore.dev>
References: <50239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50239/commits/41556ec62621f0f512a9705be9fb2e79a7316be9
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 77dcdc3a62d8..66b643c685e1 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -55,9 +55,6 @@ let format' = format; in let
 
   compress = optionalString (format' == "qcow2-compressed") "-c";
 
-  suffix = if config.nixpkgs.localSystem == config.nixpkgs.crossSystem
-           then "" else "-${config.nixpkgs.localSystem.config}";
-
   filename = "nixos." + {
     qcow2 = "qcow2";
     vpc   = "vhd";
@@ -184,7 +181,7 @@ let format' = format; in let
     nix-store --load-db < ${closureInfo}/registration
 
     echo "running nixos-install..."
-    nixos-install${suffix} --root $root --no-bootloader --no-root-passwd \
+    nixos-install --root $root --no-bootloader --no-root-passwd \
       --system ${config.system.build.toplevel} --channel ${channelSources} --substituters ""
 
     echo "copying staging root to image..."
@@ -233,7 +230,7 @@ in pkgs.vmTools.runInLinuxVM (
       ''}
 
       # Set up core system link, GRUB, etc.
-      NIXOS_INSTALL_BOOTLOADER=1 nixos-enter${suffix} --root $mountPoint -- /nix/var/nix/profiles/system/bin/switch-to-configuration boot
+      NIXOS_INSTALL_BOOTLOADER=1 nixos-enter --root $mountPoint -- /nix/var/nix/profiles/system/bin/switch-to-configuration boot
 
       # The above scripts will generate a random machine-id and we don't want to bake a single ID into all our images
       rm -f $mountPoint/etc/machine-id
