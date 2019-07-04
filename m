From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] Improve copying of zed script files
Date: Thu, 04 Jul 2019 15:54:15 +0000
Message-ID: <64306.patch.3d5daa99deff@nixpkgs.nixlore.dev>
In-Reply-To: <64306@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306/commits/3d5daa99deff92f38bfc6128b447461960ccc78d
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index b3c0ec4040da..ad6e58e6a704 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -702,19 +702,18 @@ in
         zfsSupport = true;
       };
 
-      
-      environment.etc."zfs/zed.d/all-syslog.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/all-syslog.sh";
-      environment.etc."zfs/zed.d/data-notify.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/data-notify.sh";
-      environment.etc."zfs/zed.d/pool_import-led.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/pool_import-led.sh";
-      environment.etc."zfs/zed.d/resilver_finish-notify.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/resilver_finish-notify.sh";
-      environment.etc."zfs/zed.d/resilver_finish-start-scrub.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/resilver_finish-start-scrub.sh";
-      environment.etc."zfs/zed.d/scrub_finish-notify.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/scrub_finish-notify.sh";
-      environment.etc."zfs/zed.d/statechange-led.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/statechange-led.sh";
-      environment.etc."zfs/zed.d/statechange-notify.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/statechange-notify.sh";
-      environment.etc."zfs/zed.d/vdev_attach-led.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/vdev_attach-led.sh";
-      environment.etc."zfs/zed.d/vdev_clear-led.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/vdev_clear-led.sh";
-      environment.etc."zfs/zed.d/zed-functions.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/zed-functions.sh";
-      environment.etc."zfs/zed.d/zed.rc".text = zedConf;
+      environment.etc = genAttrs (map (file: "zfs/zed.d/${file}") [
+        "all-syslog.sh"
+        "data-notify.sh"
+        "pool_import-led.sh"
+        "resilver_finish-notify.sh"
+        "resilver-finish-start-scrub.sh"
+        "scrub_finish-notify.sh"
+        "statechange-led.sh"
+        "vdev_attach-led.sh"
+        "vdev_clear-led.sh"
+        "zed-functions.sh"
+      ]) (file: { source = "${packages.zfsUser}/etc/${file}"; });
 
       system.fsPackages = [ packages.zfsUser ]; # XXX: needed? zfs doesn't have (need) a fsck
       environment.systemPackages = [ packages.zfsUser ]
