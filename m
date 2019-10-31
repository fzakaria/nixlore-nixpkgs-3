From: "Chuck" <chuck@intelligence.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/qemu-vm: New options for turning virtfs mounts off
Date: Thu, 31 Oct 2019 07:09:29 +0000
Message-ID: <72354.patch.345f1f8b7548@nixpkgs.nixlore.dev>
In-Reply-To: <72354@nixpkgs.nixlore.dev>
References: <72354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72354/commits/345f1f8b75488de2583852024a061a8349383e97
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index eb6bfa1dee75..18a3ee400ca1 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -164,8 +164,10 @@ let
           ${optionalString cfg.shareNixStore ''
             -virtfs local,path=/nix/store,security_model=none,mount_tag=store \
           ''} \
-          -virtfs local,path=$TMPDIR/xchg,security_model=none,mount_tag=xchg \
-          -virtfs local,path=''${SHARED_DIR:-$TMPDIR/xchg},security_model=none,mount_tag=shared \
+          ${optionalString cfg.shareExchangeDir ''
+            -virtfs local,path=$TMPDIR/xchg,security_model=none,mount_tag=xchg \
+            -virtfs local,path=''${SHARED_DIR:-$TMPDIR/xchg},security_model=none,mount_tag=shared \
+          ''} \
           ${drivesCmdLine config.virtualisation.qemu.drives} \
           ${toString config.virtualisation.qemu.options} \
           $QEMU_OPTS \
@@ -350,6 +352,17 @@ in
           '';
       };
 
+    virtualisation.shareExchangeDir =
+      mkOption {
+        default = true;
+        type = types.bool;
+        description =
+          ''
+            Share /tmp/shared and /tmp/xchg with the host.  These are used
+            for runInMachine, copy_from_{host,vm}, and coverage-data.
+          '';
+      };
+
     virtualisation.shareNixStore =
       mkOption {
         default = true;
@@ -712,7 +725,8 @@ in
             # Sync with systemd's tmp.mount;
             options = [ "mode=1777" "strictatime" "nosuid" "nodev" ];
           };
-        "/tmp/xchg" =
+      } // optionalAttrs cfg.shareExchangeDir
+      { "/tmp/xchg" =
           { device = "xchg";
             fsType = "9p";
             options = [ "trans=virtio" "version=9p2000.L" ];
