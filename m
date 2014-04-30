From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/38] tests/installer: fix mount
Date: Wed, 30 Apr 2014 04:06:28 +0000
Message-ID: <2449.patch.8b36bf5c59ef@nixpkgs.nixlore.dev>
In-Reply-To: <2449@nixpkgs.nixlore.dev>
References: <2449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2449/commits/8b36bf5c59ef7d2af849a0304f76a6a25b997408
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 2064675ecd94..a7f7c766157e 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -419,7 +419,7 @@ in {
         "mkfs.ext4 -L root /dev/vda3",
         "mount LABEL=root /mnt",
         "mkdir /mnt/boot",
-        "$(blkid -o export /dev/vda2); mount /dev/disk/by-uuid/$UUID /mnt/boot"
+        "$(blkid -o export /dev/vda2); mount /dev/disk/by-uuid/\\$UUID /mnt/boot"
       );
     '';
     grubIdentifier = "provided";
