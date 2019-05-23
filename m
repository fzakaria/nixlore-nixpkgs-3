From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/80] Mount all filesystems in runit
Date: Thu, 23 May 2019 20:55:14 +0000
Message-ID: <61972.patch.b9c206a980a3@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/b9c206a980a3588f8fb037866fae0bcc91ad0499
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/runit.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/system/boot/runit.nix b/nixos/modules/system/boot/runit.nix
index 09b08cebbee1..1cbf150e9a5d 100644
--- a/nixos/modules/system/boot/runit.nix
+++ b/nixos/modules/system/boot/runit.nix
@@ -175,6 +175,13 @@ with import ./runit-lib.nix { inherit pkgs lib; runit = config.runit.package; ma
          '';
          deps = [ "modprobe" ];
       };
+
+      system.activationScripts.mounts = {
+        text = ''
+          ${pkgs.utillinux}/bin/mount -aF
+        '';
+        deps = [ "specialfs" ];
+      };
     };
 
 }
