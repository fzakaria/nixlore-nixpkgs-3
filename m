From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/80] Do not mount everything in runit yet
Date: Thu, 23 May 2019 20:55:15 +0000
Message-ID: <61972.patch.a60fbff37cc0@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/a60fbff37cc0c17137f009b34439609f567470c8
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/runit.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/nixos/modules/system/boot/runit.nix b/nixos/modules/system/boot/runit.nix
index 1cbf150e9a5d..f2eb2c024643 100644
--- a/nixos/modules/system/boot/runit.nix
+++ b/nixos/modules/system/boot/runit.nix
@@ -58,9 +58,6 @@ with import ./runit-lib.nix { inherit pkgs lib; runit = config.runit.package; ma
             ln -s $(readlink -f "$i") /run/current-services/$(basename "$i")
           done
 
-          # Swap script
-          ${lib.concatStringsSep "\n\n" (map mkSwapScript config.swapDevices)}
-
           exec runsvdir -P /run/current-services/
         '';
 
@@ -175,13 +172,6 @@ with import ./runit-lib.nix { inherit pkgs lib; runit = config.runit.package; ma
          '';
          deps = [ "modprobe" ];
       };
-
-      system.activationScripts.mounts = {
-        text = ''
-          ${pkgs.utillinux}/bin/mount -aF
-        '';
-        deps = [ "specialfs" ];
-      };
     };
 
 }
