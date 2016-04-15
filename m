From: "Nahum Shalman" <nshalman@omniti.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] installer: netboot: fix some missing files
Date: Fri, 15 Apr 2016 18:57:19 +0000
Message-ID: <14740.patch.c2eeb6b4ca56@nixpkgs.nixlore.dev>
In-Reply-To: <14740@nixpkgs.nixlore.dev>
References: <14740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14740/commits/c2eeb6b4ca56db69e5ff253093815d8754c3d86e
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses feedback from @dezgeg.
With help from @bobvanderlinden.
---
 nixos/modules/installer/netboot/netboot.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index 41f79eb67cdc..ec778239d05c 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -62,13 +62,11 @@ with lib;
 
     # Create the initrd
     system.build.netbootRamdisk = pkgs.makeInitrd {
-      inherit (config.boot.initrd) compressor prepend;
+      inherit (config.boot.initrd) compressor;
+      prepend = [ "${config.system.build.initialRamdisk}/initrd" ];
 
       contents =
-        [ { object = config.system.build.bootStage1;
-            symlink = "/init";
-          }
-          { object = config.system.build.squashfsStore;
+        [ { object = config.system.build.squashfsStore;
             symlink = "/nix-store.squashfs";
           }
         ];
