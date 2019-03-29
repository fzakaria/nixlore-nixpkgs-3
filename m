From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs_unstable: 0.8.0-rc3 -> 2019-03-29
Date: Fri, 29 Mar 2019 20:10:35 +0000
Message-ID: <58553.patch.853f6be335e0@nixpkgs.nixlore.dev>
In-Reply-To: <58553@nixpkgs.nixlore.dev>
References: <58553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58553/commits/853f6be335e09670e761e50a11fba6ff4d4681dd
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 28a4836bf00e..d3b879912572 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -182,16 +182,16 @@ in {
     # incompatibleKernelVersion = "4.19";
 
     # this package should point to a version / git revision compatible with the latest kernel release
-    version = "0.8.0-rc3";
+    version = "2019-03-29";
+    rev = "1b939560be5c51deecf875af9dada9d094633bf7";
 
-    sha256 = "0wmkis0q2gbj7sgx3ipxngbgzjcf7ay353v3mglf2ay50q4da5i7";
+    sha256 = "18isg2i8ig6rp1r4ylhz1n5shksrhkzf0mpadhai71v0y21599n0";
     isUnstable = true;
 
     extraPatches = [
-      # in case this gets out of date, just send Mic92 a pull request!
       (fetchpatch {
-        url = "https://github.com/Mic92/zfs/commit/bc29b5783da0af2c80c85126a1831ce1d52bfb69.patch";
-        sha256 = "1sdcr1w2jp3djpwlf1f91hrxxmc34q0jl388smdkxh5n5bpw5gzw";
+        url = "https://www.sjau.ch/zfs/zfs_nixos_trim.patch";
+        sha256 = "0xsgdk66bdgy0pqwk7x1gn0bkdjzj486icpyy5ll3lvbycvmzf3z";
       })
     ];
 
