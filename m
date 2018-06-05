From: "vicgc" <victor.g.c@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixed nilfs2 fsck error at boot because its not needed bu the nilfs2 filesystem
Date: Tue, 05 Jun 2018 22:28:28 +0000
Message-ID: <41511.patch.ee4bb9454e1e@nixpkgs.nixlore.dev>
In-Reply-To: <41511@nixpkgs.nixlore.dev>
References: <41511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41511/commits/ee4bb9454e1e06e30c1f0396b69a1ae9df1c35dc
X-GitHub-Login: vicgc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index 92e68b72664a..de8451bbe31b 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -251,6 +251,9 @@ checkFS() {
     # Skip fsck for bcachefs - not implemented yet.
     if [ "$fsType" = bcachefs ]; then return 0; fi
 
+    # Skip fsck for nilfs2 - not needed by design and no fsck tool for this filesystem.
+    if [ "$fsType" = nilfs2 ]; then return 0; fi
+
     # Skip fsck for inherently readonly filesystems.
     if [ "$fsType" = squashfs ]; then return 0; fi
 
