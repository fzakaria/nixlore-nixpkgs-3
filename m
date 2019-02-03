From: "lassulus" <lassulus@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netboot: netboot_minimal downloads the iso and extacts it
Date: Sun, 03 Feb 2019 13:42:09 +0000
Message-ID: <55123.patch.399531bdfd86@nixpkgs.nixlore.dev>
In-Reply-To: <55123@nixpkgs.nixlore.dev>
References: <55123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55123/commits/399531bdfd86dde7a0f6af831c3d10eca62ee657
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/netboot/netboot-minimal.nix     | 34 ++++++++++++++++---
 nixos/release.nix                             |  2 +-
 2 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/installer/netboot/netboot-minimal.nix b/nixos/modules/installer/netboot/netboot-minimal.nix
index 1563501a7e01..1b99282158a7 100644
--- a/nixos/modules/installer/netboot/netboot-minimal.nix
+++ b/nixos/modules/installer/netboot/netboot-minimal.nix
@@ -1,10 +1,34 @@
 # This module defines a small netboot environment.
 
-{ ... }:
+{ config, ... }:
 
 {
-  imports =
-    [ ./netboot-base.nix
-      ../../profiles/minimal.nix
-    ];
+  imports = [
+    ../cd-dvd/installation-cd-base.nix
+  ];
+  boot.initrd.network.enable = true;
+  boot.devSize = "600m";
+
+  # TODO add all network modules
+  boot.initrd.kernelModules = [ "e1000" ];
+
+  # needed for dns in initrd
+  boot.initrd.extraUtilsCommands =''
+    cp ${pkgs.stdenv.cc.libc}/lib/libnss_dns.so.* $out/lib/
+  '';
+
+  boot.initrd.network.postCommands = ''
+    iso_link=https://releases.nixos.org$(wget -O- 'https://nixos.org/channels/nixos-${config.system.nixos.release}' | grep -o "/nixos/[^']*minimal[^']*x86_64-linux.iso")
+    wget "$iso_link" -O /dev/root
+  '';
+  boot.initrd.postMountCommands = ''
+    export stage2Init=$(find /mnt-root/nix/store -type f -name init | grep 'nixos-system' | sed 's@^/mnt-root@@')
+  '';
+
+  system.build.netbootIpxeScript = pkgs.writeTextDir "netboot.ipxe" ''
+    #!ipxe
+    kernel ${pkgs.stdenv.hostPlatform.platform.kernelTarget} init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}
+    initrd initrd
+    boot
+  '';
 }
diff --git a/nixos/release.nix b/nixos/release.nix
index df2c52ccd0b6..31cc0bf0f503 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -117,7 +117,7 @@ let
         postBuild = ''
           mkdir -p $out/nix-support
           echo "file ${kernelTarget} ${build.kernel}/${kernelTarget}" >> $out/nix-support/hydra-build-products
-          echo "file initrd ${build.netbootRamdisk}/initrd" >> $out/nix-support/hydra-build-products
+          echo "file initrd ${build.initialRamdisk}/initrd" >> $out/nix-support/hydra-build-products
           echo "file ipxe ${build.netbootIpxeScript}/netboot.ipxe" >> $out/nix-support/hydra-build-products
         '';
         preferLocalBuild = true;
