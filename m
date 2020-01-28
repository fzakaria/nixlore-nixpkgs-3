From: "Sergey Lukjanov" <me@slukjanov.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make sure copyKernels enabled if you're using zfs
Date: Tue, 28 Jan 2020 18:51:04 +0000
Message-ID: <78721.patch.bc5ebd0bc5d7@nixpkgs.nixlore.dev>
In-Reply-To: <78721@nixpkgs.nixlore.dev>
References: <78721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78721/commits/bc5ebd0bc5d737809ef27c4531faa4d998ce41c4
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index d14ba98ec48b..861cacde138b 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -365,6 +365,10 @@ in
           assertion = config.networking.hostId != null;
           message = "ZFS requires networking.hostId to be set";
         }
+        {
+          assertion = !config.boot.loader.grub.enable || config.boot.loader.grub.copyKernels;
+          message = "ZFS requires boot.loader.grub.copyKernels to be enabled";
+        }
         {
           assertion = !cfgZfs.forceImportAll || cfgZfs.forceImportRoot;
           message = "If you enable boot.zfs.forceImportAll, you must also enable boot.zfs.forceImportRoot";
