From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/88] nixos: Add storage opt to fileSystems/swapDevices
Date: Sun, 25 Dec 2016 06:09:52 +0000
Message-ID: <21403.patch.0f6f3a961e70@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/0f6f3a961e701965f10175c539f743fcace7392f
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

References a partition, disk, volume or whatever you like instead of
using a device path or label. Creating those storage devices is done by
nixpart and we can infer the right labels and/or poths from the device
tree.

I've added those hooks here, because duplicating things such as fsType,
label, options or mountPoint in the storage configuration look kinda
pointless to me.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/config/swap.nix       | 17 ++++++++++++++---
 nixos/modules/tasks/filesystems.nix | 14 ++++++++++++--
 2 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index e57ed2565a10..fa2d69b60edb 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -15,6 +15,16 @@ let
         description = "Path of the device.";
       };
 
+      storage = mkOption {
+        default = null;
+        example = "partition.swap";
+        type = types.nullOr types.str;
+        description = ''
+          Storage device from <option>storage.*</option> to use for
+          this swap device.
+        '';
+      };
+
       label = mkOption {
         example = "swap";
         type = types.str;
@@ -101,8 +111,9 @@ in
         The swap devices and swap files.  These must have been
         initialised using <command>mkswap</command>.  Each element
         should be an attribute set specifying either the path of the
-        swap device or file (<literal>device</literal>) or the label
-        of the swap device (<literal>label</literal>, see
+        swap device or file (<literal>device</literal>), the device
+        from the storage configuration (<option>storage.*</option>) or
+        the label of the swap device (<literal>label</literal>, see
         <command>mkswap -L</command>).  Using a label is
         recommended.
       '';
@@ -164,7 +175,7 @@ in
             restartIfChanged = false;
           };
 
-      in listToAttrs (map createSwapDevice (filter (sw: sw.size != null || sw.randomEncryption) config.swapDevices));
+      in listToAttrs (map createSwapDevice (filter (sw: sw.device == null && (sw.size != null || sw.randomEncryption)) config.swapDevices));
 
   };
 
diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 49ba66ad50af..7ec206a7f770 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -64,6 +64,16 @@ let
 
     options = {
 
+      storage = mkOption {
+        default = null;
+        example = "partition.root";
+        type = types.nullOr types.str;
+        description = ''
+          Storage device from <option>storage.*</option> to use for
+          this file system.
+        '';
+      };
+
       label = mkOption {
         default = null;
         example = "root-partition";
@@ -159,10 +169,10 @@ in
         (the mount options passed to <command>mount</command> using the
         <option>-o</option> flag; defaults to <literal>[ "defaults" ]</literal>).
 
-        Instead of specifying <literal>device</literal>, you can also
+        Instead of specifying <literal>device</literal>, you can also either
         specify a volume label (<literal>label</literal>) for file
         systems that support it, such as ext2/ext3 (see <command>mke2fs
-        -L</command>).
+        -L</command>) or reference a device from <option>storage.*</option>.
       '';
     };
 
