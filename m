From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/80] Enable swap
Date: Thu, 23 May 2019 20:55:09 +0000
Message-ID: <61972.patch.a15ed8ab02c1@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/a15ed8ab02c137bd23ea2a7b4d554fbbe8f64f12
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/runit.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/system/boot/runit.nix b/nixos/modules/system/boot/runit.nix
index d5aca4e250c0..7a36eb70d6c0 100644
--- a/nixos/modules/system/boot/runit.nix
+++ b/nixos/modules/system/boot/runit.nix
@@ -44,6 +44,12 @@ with import ./runit-lib.nix { inherit pkgs lib; runit = config.runit.package; ma
           ${pkgs.utillinux}/bin/swapon -ae
         '';
 
+        mkSwapScript = sw: ''
+          # Swap script for ${sw.device}
+          echo "Activating swap ${sw.device}"
+          swapon ${sw.realDevice}
+        '';
+
         runit2 = pkgs.writeScript "runit2" ''
           #!${pkgs.runtimeShell} -e
           mkdir -p /run/current-services/
@@ -52,6 +58,9 @@ with import ./runit-lib.nix { inherit pkgs lib; runit = config.runit.package; ma
             ln -s $(readlink -f "$i") /run/current-services/$(basename "$i")
           done
 
+          # Swap script
+          ${map mkSwapScript config.swapDevices}
+
           exec runsvdir -P /run/current-services/
         '';
 
