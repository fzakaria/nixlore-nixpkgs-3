From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] linux-testing: 4.6-rc7 -> 4.7-rc1
Date: Wed, 20 Jul 2016 18:54:36 +0000
Message-ID: <17128.patch.c6feddf96390@nixpkgs.nixlore.dev>
In-Reply-To: <17128@nixpkgs.nixlore.dev>
References: <17128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17128/commits/c6feddf96390107ee6c1620ca384177568578f11
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-testing.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-testing.nix b/pkgs/os-specific/linux/kernel/linux-testing.nix
index 2c4679bf147b..06fff295bddf 100644
--- a/pkgs/os-specific/linux/kernel/linux-testing.nix
+++ b/pkgs/os-specific/linux/kernel/linux-testing.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchurl, perl, buildLinux, ... } @ args:
 
 import ./generic.nix (args // rec {
-  version = "4.6-rc7";
-  modDirVersion = "4.6.0-rc7";
-  extraMeta.branch = "4.6";
+  version = "4.7-rc1";
+  modDirVersion = "4.7.0-rc1";
+  extraMeta.branch = "4.7";
 
   src = fetchurl {
     url = "mirror://kernel/linux/kernel/v4.x/testing/linux-${version}.tar.xz";
-    sha256 = "1xlk0329plg1i2wnjmh4lq000q8hbh4vxyaqpa5rkbwmad20hzcc";
+    sha256 = "17crymplxllibrpjgapr8a2saz7wl9l6zpn4wi4b62p74x3jxd3s";
   };
 
   features.iwlwifi = true;
