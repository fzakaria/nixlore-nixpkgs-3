From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Also include the required .link unit for udev to actually do the renaming
Date: Tue, 17 Sep 2019 08:30:17 +0000
Message-ID: <68953.patch.2368792f21b2@nixpkgs.nixlore.dev>
In-Reply-To: <68953@nixpkgs.nixlore.dev>
References: <68953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68953/commits/2368792f21b2f8bea67c46f9caccef355540aaf3
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this will respect the kernel parameter that disables predictible naming
I think, so I think the nixos Option for disabling predictible naming
should still work
---
 nixos/modules/system/boot/stage-1-init.sh |  2 ++
 nixos/modules/system/boot/stage-1.nix     | 11 +++++++++--
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index b817a45deba3..7cee2a80dffd 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -204,6 +204,8 @@ done
 # Create device nodes in /dev.
 @preDeviceCommands@
 echo "running udev..."
+mkdir -p /etc/systemd
+ln -sfn @linkUnits@ /etc/systemd/network
 mkdir -p /etc/udev
 ln -sfn @udevRules@ /etc/udev/rules.d
 mkdir -p /dev/.mdadm
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index b138ce48d5d4..bba5c1a2f2fd 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -197,7 +197,14 @@ let
       fi
     ''; # */
 
-
+  # Required for udev to set up predictible interfaces names
+  linkUnits = pkgs.runCommand "link-units" {
+      allowedReferences = [ extraUtils ];
+      preferLocalBuild = true;
+  } ''
+    mkdir -p $out
+    cp -v ${udev}/lib/systemd/network/99-default.link $out/
+  '';
   udevRules = pkgs.runCommand "udev-rules" {
       allowedReferences = [ extraUtils ];
       preferLocalBuild = true;
@@ -259,7 +266,7 @@ let
       ${pkgs.buildPackages.busybox}/bin/ash -n $target
     '';
 
-    inherit udevRules extraUtils modulesClosure;
+    inherit udevRules extraUtils modulesClosure linkUnits;
 
     inherit (config.boot) resumeDevice;
 
