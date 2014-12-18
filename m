From: "Mathijs Kwik" <mathijs@bluescreen303.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: make networking options configurable
Date: Thu, 18 Dec 2014 15:25:17 +0000
Message-ID: <5388.patch.6cdacdd4a216@nixpkgs.nixlore.dev>
In-Reply-To: <5388@nixpkgs.nixlore.dev>
References: <5388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5388/commits/6cdacdd4a2164047efe89c6a87f689fefefee85f
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index a7610b3e11a0..49376bab41e6 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -57,8 +57,7 @@ let
           -name ${vmName} \
           -m ${toString config.virtualisation.memorySize} \
           ${optionalString (pkgs.stdenv.system == "x86_64-linux") "-cpu kvm64"} \
-          -net nic,vlan=0,model=virtio \
-          -net user,vlan=0''${QEMU_NET_OPTS:+,$QEMU_NET_OPTS} \
+          ${concatStringsSep " " config.virtualisation.qemuNetworkingOptions} \
           -virtfs local,path=/nix/store,security_model=none,mount_tag=store \
           -virtfs local,path=$TMPDIR/xchg,security_model=none,mount_tag=xchg \
           -virtfs local,path=''${SHARED_DIR:-$TMPDIR/xchg},security_model=none,mount_tag=shared \
@@ -180,6 +179,23 @@ in
           '';
       };
 
+    virtualisation.qemuNetworkingOptions =
+      mkOption {
+        default = [
+          "-net nic,vlan=0,model=virtio"
+          "-net user,vlan=0\${QEMU_NET_OPTS:+,$QEMU_NET_OPTS}"
+        ];
+        type = types.listOf types.str;
+        description = ''
+          Networking-related command-line options that should be passed to qemu.
+          The default is to use userspace networking (slirp).
+
+          If you override this option, be adviced to keep
+          ''${QEMU_NET_OPTS:+,$QEMU_NET_OPTS} (as seen in the default)
+          to keep the default runtime behaviour.
+        '';
+      };
+
     virtualisation.graphics =
       mkOption {
         default = true;
