From: "chrisaw" <chrisaw@melody.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] #39225 - added fix for zfs dracut support
Date: Thu, 26 Apr 2018 21:35:03 +0000
Message-ID: <39574.patch.e0655f93c004@nixpkgs.nixlore.dev>
In-Reply-To: <39574@nixpkgs.nixlore.dev>
References: <39574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39574/commits/e0655f93c004e77dea33ae39307d22b8d9f2b3af
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index bdc43a092f7f..4e5154dafb83 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -130,6 +130,11 @@ let
 
         # Remove tests because they add a runtime dependency on gcc
         rm -rf $out/share/zfs/zfs-tests
+
+        # Add modprobe zfs if missing ()
+        if ! grep --quiet 'modprobe zfs' $(out)/lib/dracut/90zfs/mount-zfs.sh; then
+          sed -i '/udevadm settle/s/^/modprobe zfs 2>\/dev\/null&\n/' $(out)/lib/dracut/90zfs/mount-zfs.sh
+        fi
       '';
 
       outputs = [ "out" ] ++ optionals buildUser [ "lib" "dev" ];
@@ -153,7 +158,7 @@ in {
   # to be adapted
   zfsStable = common {
     # comment/uncomment if breaking kernel versions are known
-    incompatibleKernelVersion = "4.16";
+    #incompatibleKernelVersion = "";
 
     # this package should point to the latest release.
     version = "0.7.8";
@@ -172,7 +177,7 @@ in {
 
   zfsUnstable = common rec {
     # comment/uncomment if breaking kernel versions are known
-    incompatibleKernelVersion = "4.16";
+    #incompatibleKernelVersion = "";
 
     # this package should point to a version / git revision compatible with the latest kernel release
     version = "2018-04-10";
@@ -195,7 +200,7 @@ in {
   # also remove boot.zfs.enableLegacyCrypto
   zfsLegacyCrypto = common {
     # comment/uncomment if breaking kernel versions are known
-    incompatibleKernelVersion = "4.16";
+    #incompatibleKernelVersion = "";
 
     # this package should point to a version / git revision compatible with the latest kernel release
     version = "2018-02-01";
