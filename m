From: "Clemens Fruhwirth" <clemens@endorphin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zfs: 0.7.6 -> 0.7.7
Date: Tue, 20 Mar 2018 09:17:11 +0000
Message-ID: <37424.patch.680744a36aa1@nixpkgs.nixlore.dev>
In-Reply-To: <37424@nixpkgs.nixlore.dev>
References: <37424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37424/commits/680744a36aa12aaa2ddb1c05f0c481e2f2329c41
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 868e354c7b55..4a120a20624c 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, utillinux, nukeReferences, coreutils, fetchpatch
+{ stdenv, fetchFromGitHub, autoreconfHook, utillinux, nukeReferences, coreutils, fetchpatch, perl
 , configFile ? "all"
 
 # Userspace dependencies
@@ -71,6 +71,9 @@ let
           substituteInPlace "$f" --replace "/lib/udev/vdev_id" "$out/lib/udev/vdev_id"
         done
 
+        # ./scripts/enum-extract.pl does not exist in older branches such as legacy crypto
+        substituteInPlace ./scripts/enum-extract.pl   --replace "/usr/bin/perl"           "${perl}/bin/perl" || true
+
         ./autogen.sh
       '';
 
@@ -142,9 +145,9 @@ in {
     incompatibleKernelVersion = null;
 
     # this package should point to the latest release.
-    version = "0.7.6";
+    version = "0.7.7";
 
-    sha256 = "1k3a69zfdk4ia4z2l69lbz0mj26bwdanxd2wynkdpm2kl3zjj18h";
+    sha256 = "0lrzy27sh1cinkf04ki2vfjrgpgbiza2s59i2by45qdd8kmkcc5r";
 
     extraPatches = [
       (fetchpatch {
