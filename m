From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Shortened description
Date: Sat, 03 Feb 2018 16:50:49 +0000
Message-ID: <34559.patch.a97f21d267bd@nixpkgs.nixlore.dev>
In-Reply-To: <34559@nixpkgs.nixlore.dev>
References: <34559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34559/commits/a97f21d267bde34d8354f859a6bcdff921ea7450
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 42 ++++++-------------------
 1 file changed, 10 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index c62d85ca6f44..71de150d6a83 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -83,38 +83,16 @@ in
         type = types.bool;
         default = false;
         description = ''
-          Use ZFS with latest crypto stability patches. This was merged into
-          zfs master on feb 2, 2018. Those stability patches features a format
-          change for encrypted datasets. Old native encrypted datasets can still
-          be accessed but as read-only.
-          See https://github.com/zfsonlinux/zfs/pull/6864 for more details.
-
-          If you have not created the root dataset as encrypted dataset but
-          used a childset as encryption root like the Nixos Wiki suggested ->
-          zroot/root/nixos (where 'zroot' is not encrypted but 'root' is encryp-
-          ted and nixos is encrypted as well due to inheritance), then updating
-          to the new format is a simlpe matter - you just need to have the free
-          space to do so:
-          0. Create a snapshot:
-                zfs snapshot zpool/root/nixos@now
-          1. Create a custom Nixos iso with crypto stability patch enabled
-          2. Boot into that live environment
-          3. Import the pool and load the key
-          4. Create a new encrypted dataset, e.g.
-                zfs create -o encryption=aes-256-gcm -o keyformat=passphrase
-                -o mountpoint=none zroot/rootNEW
-          5. Use zfs send and receive to copy the data to new format:
-                zfs send zpool/root/nixos@now | zfs receive zpool/rootNew/nixos
-          6. Set correct mountpoint for the newly created dataset:
-                zfs set moutpoint=legacy zpool/root/New/nixos
-          7. Rename the old dataset and the new one:
-                zfs rename zpool/root zpool/rootOLD
-                zfs rename zpool/rootNEW zpool/root
-          8. That should allow to boot Nixos already with new format. If you
-          other encrypted mounts, you will probably need to convert them to new
-          format as well first.
-          If you have encrypted your root dataset you will need to nuke it
-          and re-create completely anew.
+          Enabling this option will install a development version of ZFS on Linux
+          that contains a format change for encrypted dataset. Once installed and
+          booted, you can still access encrypted datasets that were created prior
+          to this version but they can only be mounted as read-only.
+
+          For migration strategies from old format to this new one, check the Wiki:
+          https://nixos.wiki/wiki/NixOS_on_ZFS#Encrypted_Dataset_Format_Change
+
+          See https://github.com/zfsonlinux/zfs/pull/6864 for more details about
+          the stability patches.
           '';
       };
 
