From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs_2_3: 2.3.9 -> 2.3.10
Date: Wed, 23 Dec 2026 05:08:13 +0000
Message-ID: <606276.patch.daab055268d5@nixpkgs.nixlore.dev>
In-Reply-To: <606276@nixpkgs.nixlore.dev>
References: <606276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606276/commits/daab055268d5a1bb04646bcabf2029b87ecd506e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openzfs/zfs/compare/zfs-2.3.9...zfs-2.3.10

Changelog: https://github.com/openzfs/zfs/releases/tag/zfs-2.3.10
---
 pkgs/os-specific/linux/zfs/2_3.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/2_3.nix b/pkgs/os-specific/linux/zfs/2_3.nix
index cd6312786921..82a77e34338e 100644
--- a/pkgs/os-specific/linux/zfs/2_3.nix
+++ b/pkgs/os-specific/linux/zfs/2_3.nix
@@ -12,10 +12,10 @@ callPackage ./generic.nix args {
   kernelModuleAttribute = "zfs_2_3";
 
   kernelMinSupportedMajorMinor = "4.18";
-  kernelMaxSupportedMajorMinor = "7.2";
+  kernelMaxSupportedMajorMinor = "7.3";
 
   # this package should point to the latest release.
-  version = "2.3.9";
+  version = "2.3.10";
 
   tests = {
     inherit (nixosTests.zfs) series_2_3;
@@ -29,5 +29,5 @@ callPackage ./generic.nix args {
     amarshall
   ];
 
-  hash = "sha256-JQc9JOJLrqKUqFowg+Bs2d2YWQXBjTqCCelL5JpnvyQ=";
+  hash = "sha256-X1lBufvYCSoRVNKfNNCrSB6WRzg1O4fTQcV3rNYPAdY=";
 }
