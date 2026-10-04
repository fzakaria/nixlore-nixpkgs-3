From: "Patrick Shaw" <mail@patrickshaw.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/lib/utils: /.rw-etc now always mounted in initrd
Date: Sun, 04 Oct 2026 11:50:57 +0000
Message-ID: <570131.patch.edbcfe438551@nixpkgs.nixlore.dev>
In-Reply-To: <570131@nixpkgs.nixlore.dev>
References: <570131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570131/commits/edbcfe438551900099a73288ba2411df410ade2c
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The /etc overlay is set up during initrd. If you have a separate mount
for /.rw-etc but it's not mounted during initrd, /etc's overlay won't
use your /.rw-etc mount. Added /.rw-etc to pathsNeededForBoot
so downstream consumers don't need to remember to set neededForBoot to
avoid this problem.
---
 nixos/lib/utils.nix                            | 1 +
 nixos/tests/activation/etc-overlay-mutable.nix | 1 -
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 224d7ad90330..4c57ac5d306d 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -93,6 +93,7 @@ let
       "/var/lib"
       "/var/lib/nixos"
       "/etc"
+      "/.rw-etc"
       "/usr"
     ];
     fsNeededForBoot = fs: fs.neededForBoot || elem fs.mountPoint pathsNeededForBoot;
diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
index 57cf67d2fbb9..5df90af66b5c 100644
--- a/nixos/tests/activation/etc-overlay-mutable.nix
+++ b/nixos/tests/activation/etc-overlay-mutable.nix
@@ -69,7 +69,6 @@
       device = "/dev/disk/by-id/virtio-rw-etc";
       fsType = "ext4";
       autoFormat = true;
-      neededForBoot = true;
     };
   };
 
