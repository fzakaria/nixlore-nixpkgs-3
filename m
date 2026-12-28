From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs_2_3: 2.3.9 -> 2.3.10
Date: Mon, 28 Dec 2026 03:13:11 +0000
Message-ID: <608322.patch.d3876f348a35@nixpkgs.nixlore.dev>
In-Reply-To: <608322@nixpkgs.nixlore.dev>
References: <608322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608322/commits/d3876f348a35965cf89ea5cdbae5fa7dc1336282
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openzfs/zfs/compare/zfs-2.3.9...zfs-2.3.10

Changelog: https://github.com/openzfs/zfs/releases/tag/zfs-2.3.10
(cherry picked from commit daab055268d5a1bb04646bcabf2029b87ecd506e)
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
