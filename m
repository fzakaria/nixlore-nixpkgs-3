From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/38] tests/installer: Fix simple tests
Date: Wed, 30 Apr 2014 04:06:30 +0000
Message-ID: <2449.patch.429f785135eb@nixpkgs.nixlore.dev>
In-Reply-To: <2449@nixpkgs.nixlore.dev>
References: <2449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2449/commits/429f785135ebca304767ecf435b5d5e979c2f3f2
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 93b6182a09cf..4fceb19f2342 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -404,7 +404,7 @@ in {
         "sgdisk -n 1:0:+1M -n 2:0:+100M -N 3 -t 1:ef02 -t 2:8200 -t 3:8300 -c 3:root /dev/vda",
         "mkswap /dev/vda2 -L swap",
         "swapon -L swap",
-        "mkfs.ext4 -L root /dev/vda2",
+        "mkfs.ext4 -L root /dev/vda3",
         "mount LABEL=root /mnt",
       );
     '';
@@ -423,7 +423,7 @@ in {
         "mkfs.ext4 -L root /dev/vda4",
         "mount LABEL=root /mnt",
         "mkdir /mnt/boot",
-        "$(blkid -o export /dev/vda2); mount /dev/disk/by-uuid/\\$UUID /mnt/boot"
+        "$(blkid -o export /dev/vda2); mount /dev/disk/by-uuid/\$UUID /mnt/boot"
       );
     '';
     grubIdentifier = "provided";
