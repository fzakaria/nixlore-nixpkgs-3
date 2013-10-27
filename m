From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add ZFS dependencies to the initrd so that the zpool command works. Additionally, add a hack to force the zpool import command to wait until device nodes have come up.
Date: Sun, 27 Oct 2013 09:41:41 +0000
Message-ID: <1128.patch.9f4ea8f0b200@nixpkgs.nixlore.dev>
In-Reply-To: <1128@nixpkgs.nixlore.dev>
References: <1128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1128/commits/9f4ea8f0b200062a6724a4fa7797eee803abc80e
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index c1955b146918..071e139d075e 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -55,11 +55,13 @@ in
           cp -v ${kernel.zfs}/sbin/zfs $out/bin
           cp -v ${kernel.zfs}/sbin/zdb $out/bin
           cp -v ${kernel.zfs}/sbin/zpool $out/bin
+          cp -v ${kernel.zfs}/sbin/mount.zfs $out/bin
+          cp -pdv ${kernel.zfs}/lib/lib*.so* $out/lib
+          cp -pdv ${pkgs.zlib}/lib/lib*.so* $out/lib
         '';
       postDeviceCommands =
         ''
-          zpool import -f -a -d /dev
-          zfs mount -a
+          zpool import -N -a -f
         '';
     };
 
@@ -70,7 +72,7 @@ in
         Type = "oneshot";
         RemainAfterExit = true;
         restartIfChanged = false;
-        ExecStart = "${kernel.zfs}/sbin/zpool import -f -a -d /dev";
+        ExecStart = "${kernel.zfs}/sbin/zpool import -N -a";
       };
     };
 
