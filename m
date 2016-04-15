From: "Nahum Shalman" <nshalman@omniti.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] installer: netboot: remove extraneous bits
Date: Fri, 15 Apr 2016 18:57:18 +0000
Message-ID: <14740.patch.82b65de7711a@nixpkgs.nixlore.dev>
In-Reply-To: <14740@nixpkgs.nixlore.dev>
References: <14740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14740/commits/82b65de7711acb5044fb2440faf4f8373f4ceb37
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove netbootKernelAppend and netbootTestScript
(per feedback from @bobvanderlinden)
---
 nixos/modules/installer/netboot/netboot.nix | 2 --
 nixos/release.nix                           | 2 --
 2 files changed, 4 deletions(-)

diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index 4543431e57a2..41f79eb67cdc 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -74,8 +74,6 @@ with lib;
         ];
     };
 
-    system.build.netbootKernelAppend = pkgs.writeTextDir "kernelAppend" "init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}";
-    system.build.netbootTestScript = pkgs.writeTextDir "testScript" "qemu-system-x86_64 --enable-kvm -m 2G -curses -serial mon:stdio -boot order=n -net nic,model=e1000 -net user,tftp=result/,bootfile=netboot.ipxe";
     system.build.netbootIpxeScript = pkgs.writeTextDir "netboot.ipxe" "#!ipxe\nkernel bzImage init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams} console=ttyS0\ninitrd initrd\nboot";
 
     boot.loader.timeout = 10;
diff --git a/nixos/release.nix b/nixos/release.nix
index f369e434661f..ee7500419738 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -115,8 +115,6 @@ in rec {
     pkgs.symlinkJoin "netboot" [
       build.netbootRamdisk
       build.kernel
-      build.netbootKernelAppend
-      build.netbootTestScript
       build.netbootIpxeScript
     ];
 
