From: =?utf-8?q?Robert_Tr=C3=B6ger?= <code@troeger.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grsecurity: add support for proprietary nvidia video driver
Date: Thu, 27 Apr 2017 18:48:25 +0000
Message-ID: <25276.patch.a3e9bc1c6d23@nixpkgs.nixlore.dev>
In-Reply-To: <25276@nixpkgs.nixlore.dev>
References: <25276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25276/commits/a3e9bc1c6d23daea5243b990bc953f17a6a7d992
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/grsecurity.nix         |  9 ++++++++-
 pkgs/os-specific/linux/nvidia-x11/generic.nix |  7 ++++++-
 pkgs/top-level/all-packages.nix               | 13 ++++++++++++-
 3 files changed, 26 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/grsecurity.nix b/nixos/modules/security/grsecurity.nix
index 657b059faf2e..f29a49246295 100644
--- a/nixos/modules/security/grsecurity.nix
+++ b/nixos/modules/security/grsecurity.nix
@@ -54,7 +54,14 @@ in
 
   config = mkIf cfg.enable {
 
-    boot.kernelPackages = mkForce pkgs.linuxPackages_grsec_nixos;
+    # Select the right Grsecurity enabled kernel
+    # The kernel for the proprietary nvidia driver has PAX_RAP and PAX_KERNEXEC_PLUGIN_METHOD_OR disabled
+    boot.kernelPackages = 
+      if (any (x: x == "nvidia") config.services.xserver.videoDrivers)
+      then
+        mkForce pkgs.linuxPackages_grsec_nvidia
+      else
+        mkForce pkgs.linuxPackages_grsec_nixos;
 
     boot.kernelParams = [ "grsec_sysfs_restrict=0" ]
       ++ optional cfg.disableEfiRuntimeServices "noefi";
diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index 9441ce772c83..225d7c49cd39 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -59,7 +59,12 @@ let
                    ]
               else [ (fetchurl {
                       url = https://git.archlinux.org/svntogit/packages.git/plain/trunk/kernel_4.10.patch?h=packages/nvidia;  sha256 = "0zhpx3baq2pca2pmz1af5cp2nzjxjx0j9w5xrdy204mnv3v2708z";
-                     }) ];
+                     })
+                     (optional (kernel.features.grsecurity or false) (fetchurl {
+                         url = https://gitweb.gentoo.org/repo/gentoo.git/plain/x11-drivers/nvidia-drivers/files/nvidia-drivers-375.20-pax.patch;
+                         sha256 = "0aw9svrxiz513l8v87djdwbzh4xvl0777v633p00psp3j6fs2nqn";
+                     }))
+                   ];
 
     inherit version useGLVND useProfiles;
     inherit (stdenv) system;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 867190d3845d..7de23cbbb92e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11915,7 +11915,18 @@ with pkgs;
 
   linuxPackages_grsec_nixos =
     recurseIntoAttrs (linuxPackagesFor linux_grsec_nixos);
-
+    
+  # Grsecurity kernel for proprietary nvidia driver
+  linux_grsec_nvidia = linux_grsec_nixos.override (old: {
+    extraConfig = old.extraConfig + ''
+      PAX_RAP n
+      PAX_KERNEXEC_PLUGIN_METHOD_OR n
+    '';
+  });
+  
+  linuxPackages_grsec_nvidia =
+    recurseIntoAttrs (linuxPackagesFor pkgs.linux_grsec_nvidia);
+    
   # An unsupported grsec xen guest kernel
   linux_grsec_server_xen = linux_grsec_nixos.override {
     extraConfig = ''
