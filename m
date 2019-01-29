From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] initrd: Fixed to include/use modprobe config files
Date: Tue, 29 Jan 2019 16:24:01 +0000
Message-ID: <54891.patch.59489d719461@nixpkgs.nixlore.dev>
In-Reply-To: <54891@nixpkgs.nixlore.dev>
References: <54891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54891/commits/59489d719461ec9a1207a60a5bde085aaf95554c
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch reintroduces modprobe nixos config that has been deactivate by 4a4c051.
It has been removed since the firmware was included in the initrd
(inflating it by more than 120M).

The firmware is removed from the initrd closure.
---
 nixos/modules/system/boot/stage-1.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 4c2d130d5a5d..ab44ece9fed1 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -300,6 +300,15 @@ let
         { object = pkgs.writeText "mdadm.conf" config.boot.initrd.mdadmConf;
           symlink = "/etc/mdadm.conf";
         }
+        { object = pkgs.runCommand "initrd-kmod-nixos" {
+              src = config.environment.etc."modprobe.d/nixos.conf".source;
+              preferLocalBuild = true;
+            } ''
+              target=$out
+              ${pkgs.buildPackages.perl}/bin/perl -0pe 's/options firmware_class(.+?)\n//s;' $src > $out
+            '';
+	        symlink = "/etc/modprobe.d/nixos.conf";
+	      }
         { object = pkgs.runCommand "initrd-kmod-blacklist-ubuntu" {
               src = "${pkgs.kmod-blacklist-ubuntu}/modprobe.conf";
               preferLocalBuild = true;
