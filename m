From: "Rob Vermaas" <rob.vermaas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] Remove kill -9 -1 from initrd of amazon-image.nix. This causes a kernel panic.
Date: Tue, 26 Apr 2016 09:01:14 +0000
Message-ID: <14995.patch.19a3dd82430d@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/19a3dd82430def5dbb2816bc285da1fccb07ba64
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed5920ec6552be6a1e03b15a21db9f3c792898eb)
---
 nixos/modules/virtualisation/amazon-image.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index 3d77479eb8e3..cd2083622efb 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -64,7 +64,6 @@ in
         # Force udev to exit to prevent random "Device or resource busy
         # while trying to open /dev/xvda" errors from fsck.
         udevadm control --exit || true
-        kill -9 -1
       '';
 
     # Mount all formatted ephemeral disks and activate all swap devices.
