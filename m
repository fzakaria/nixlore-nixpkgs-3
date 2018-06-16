From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: Improve import handling
Date: Sat, 16 Jun 2018 01:44:24 +0000
Message-ID: <42087.patch.312e3bad86e0@nixpkgs.nixlore.dev>
In-Reply-To: <42087@nixpkgs.nixlore.dev>
References: <42087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42087/commits/312e3bad86e0bf1add9bc78ee8371b31c314f541
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index b8a420b7d745..16ba6de5c1cf 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -342,7 +342,7 @@ in
               sleep 0.25
               echo -n .
               trial=$(($trial + 1))
-              if [[ $trial -eq 60 ]]; then
+              if [[ $trial -eq 240 ]]; then
                 break
               fi
             done
@@ -393,7 +393,21 @@ in
             };
             script = ''
               zpool_cmd="${packages.zfsUser}/sbin/zpool"
-              ("$zpool_cmd" list "${pool}" >/dev/null) || "$zpool_cmd" import -d ${cfgZfs.devNodes} -N ${optionalString cfgZfs.forceImportAll "-f"} "${pool}"
+              imported() {
+                "$zpool_cmd" list "${pool}" >/dev/null 2>/dev/null
+              }
+              imported && exit
+              echo -n "importing ZFS pool \"${pool}\"..."
+              # Loop across the import until it succeeds, because the devices needed may not be discovered yet.
+              for trial in `seq 1 60`; do
+                "$zpool_cmd" import -d ${cfgZfs.devNodes} -N ${optionalString cfgZfs.forceImportAll "-f"} "${pool}" && break
+                sleep 1
+              done
+              if imported; then
+                echo "Successfully imported ${pool}"
+              else
+                exit 1
+              fi
             '';
           };
 
