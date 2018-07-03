From: "Frank Doepper" <fd@taz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/zfs: load encryption keys for all pools
Date: Tue, 03 Jul 2018 15:30:19 +0000
Message-ID: <42920.patch.f49fb6873930@nixpkgs.nixlore.dev>
In-Reply-To: <42920@nixpkgs.nixlore.dev>
References: <42920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42920/commits/f49fb68739306d9aed99e09f1ca2c80c9f762227
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #41838

At the moment it works fine for "file://" keys, but does not work for
dataPools with "prompt" keys, because the passphrase cannot be entered
(yet).

(cherry picked from commit a254d9d519a0bac3226a9240b9c6e7c2cc140d23)
---
 nixos/modules/tasks/filesystems/zfs.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 0fe820adb1cd..32ee3d6782c9 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -171,6 +171,9 @@ in
         default = config.boot.zfs.enableUnstable;
         description = ''
           Request encryption keys or passwords for all encrypted datasets on import.
+          This works for root pools with keylocation prompt or file, and for data
+          pools with keylocation file. Data pools with prompt are not working, because
+          the prompt is not handled by systemd yet.
 
           Dataset encryption is only supported in zfsUnstable at the moment.
         '';
@@ -391,7 +394,9 @@ in
             };
             script = ''
               zpool_cmd="${packages.zfsUser}/sbin/zpool"
+              zfs_cmd="${packages.zfsUser}/sbin/zfs"
               ("$zpool_cmd" list "${pool}" >/dev/null) || "$zpool_cmd" import -d ${cfgZfs.devNodes} -N ${optionalString cfgZfs.forceImportAll "-f"} "${pool}"
+              ${optionalString cfgZfs.requestEncryptionCredentials "\"$zfs_cmd\" load-key -r \"${pool}\""}
             '';
           };
 
