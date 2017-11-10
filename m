From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] adding VIRTIO_PCI for nixops
Date: Fri, 10 Nov 2017 02:23:18 +0000
Message-ID: <31463.patch.7e5673d04d25@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463/commits/7e5673d04d2519bd1cbcd279971a0ba0c8520358
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/config.nix        |  3 ++-
 pkgs/os-specific/linux/kernel/linux-4.9.nix     | 12 +++++++++++-
 pkgs/os-specific/linux/kernel/manual-config.nix |  5 ++---
 3 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/config.nix b/pkgs/os-specific/linux/kernel/config.nix
index e5dc9460aa3f..dd7ec4d16232 100644
--- a/pkgs/os-specific/linux/kernel/config.nix
+++ b/pkgs/os-specific/linux/kernel/config.nix
@@ -89,7 +89,8 @@ stdenv.mkDerivation rec {
 
     # e.g. "bzImage"
     kernelTarget = stdenv.platform.kernelTarget;
-    autoModules = stdenv.platform.kernelAutoModules;
+    # HHHAAAACCKKK
+    autoModules = false; # stdenv.platform.kernelAutoModules;
     preferBuiltin = stdenv.platform.kernelPreferBuiltin or false;
     # kernel ARCH
     arch = stdenv.platform.kernelArch;
diff --git a/pkgs/os-specific/linux/kernel/linux-4.9.nix b/pkgs/os-specific/linux/kernel/linux-4.9.nix
index 3e3626cb39d4..7b57056383bb 100644
--- a/pkgs/os-specific/linux/kernel/linux-4.9.nix
+++ b/pkgs/os-specific/linux/kernel/linux-4.9.nix
@@ -1,9 +1,19 @@
-{ stdenv, hostPlatform, fetchurl, perl, buildLinux, ... } @ args:
+{ stdenv, hostPlatform, fetchurl, perl, buildLinux, callPackage, ... } @ args:
 
 import ./generic.nix (args // rec {
   version = "4.9.65";
   extraMeta.branch = "4.9";
 
+  ignoreConfigErrors = true;
+
+  extraConfig=''
+    VIRTIO_PCI y
+    VIRTIO_PCI_LEGACY y
+    VIRTIO_BALLOON m
+    VIRTIO_INPUT m
+    VIRTIO_MMIO m
+    '';
+
   src = fetchurl {
     url = "mirror://kernel/linux/kernel/v4.x/linux-${version}.tar.xz";
     sha256 = "15a8a7p6i2dgiglps22cwsy5gsfkc39fy4jzvhjwz8s9fn3p1fi4";
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 269e9117f654..a0d21ab5cdb9 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -105,10 +105,9 @@ let
 
       # why this
       preUnpack = ''
-      #   mkdir build
-      #   export buildRoot="$PWD/build"
       '';
-      autoModules = stdenv.platform.kernelAutoModules;
+      # HAAAACCKKKKK
+      autoModules = false; # stdenv.platform.kernelAutoModules;
       preferBuiltin = stdenv.platform.kernelPreferBuiltin or false;
       arch = stdenv.platform.kernelArch;
       kernelBaseConfig = stdenv.platform.kernelBaseConfig;
