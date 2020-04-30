From: "Roberto Frenna" <roberto.frenna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/make-ext4-fs: always allow execution of resize2fs
Date: Thu, 30 Apr 2020 00:07:04 +0000
Message-ID: <86366.patch.115ccd5ce117@nixpkgs.nixlore.dev>
In-Reply-To: <86366@nixpkgs.nixlore.dev>
References: <86366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86366/commits/115ccd5ce1170636695466b3b1b25f84dcacaf0b
X-GitHub-Login: Robertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the `-f` flag, `resize2fs` checks that the last time where the
filesystem was checked is greater or equal than the last time is mounted.
This currently works due to a bug in `cptofs`
(https://github.com/lkl/linux/issues/488) and it breaks on slower systems
when the last mount time is greater than 1970-01-01 00:00:01.

To fix this, either we allow `fsck` to update the "last checked" timestamp
on the filesystem, which requires to replace the `-n` option with `-y`,
or we force `resize2fs` to skip these checks. Since we're only dealing
with an image file which is checked immediately before resizing, it is
safe to bypass this check as `fsck` will fail if the filesystem is unclean.
---
 nixos/lib/make-ext4-fs.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
index 627ac324cf57..b474fd4dd831 100644
--- a/nixos/lib/make-ext4-fs.nix
+++ b/nixos/lib/make-ext4-fs.nix
@@ -73,7 +73,14 @@ pkgs.stdenv.mkDerivation {
       fi
 
       echo "Resizing to minimum allowed size"
-      resize2fs -M $img
+      # The previous fsck is executed read-only, and it doesn't update the timestamp bundled
+      # in the EXT filesystem which holds the time it was last checked. If resize2fs is run
+      # without the -f flag, it would fail since it only allows to run if the file system was
+      # checked after its last mount. Since the filesystem was deemed safe by fsck immediately
+      # before, we can safely let resize2fs skip these checks.
+      # Note that due to a regression in cptofs and some other fortunate coincidences this worked
+      # before, but it will break when the regression in LKL is fixed.
+      resize2fs -f -M $img
 
       # And a final fsck, because of the previous truncating.
       fsck.ext4 -n -f $img
