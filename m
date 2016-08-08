From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualbox-image module: add virtualBoxImage
Date: Mon, 08 Aug 2016 02:47:28 +0000
Message-ID: <17587.patch.bd2af43efbd4@nixpkgs.nixlore.dev>
In-Reply-To: <17587@nixpkgs.nixlore.dev>
References: <17587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17587/commits/bd2af43efbd45f2bdd799b3d20c5306fd82d9942
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix                     | 4 +++-
 nixos/modules/virtualisation/virtualbox-image.nix | 8 ++++++--
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 63666c99b230..8e3f34db7025 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -22,6 +22,8 @@
 , # Shell code executed after the VM has finished.
   postVM ? ""
 
+, outputs ? [ "out" ]
+
 , name ? "nixos-disk-image"
 
 , format ? "raw"
@@ -41,7 +43,7 @@ pkgs.vmTools.runInLinuxVM (
       buildInputs = [ pkgs.utillinux pkgs.perl pkgs.e2fsprogs pkgs.parted ];
       exportReferencesGraph =
         [ "closure" config.system.build.toplevel ];
-      inherit postVM;
+      inherit postVM outputs;
       memSize = 1024;
     }
     ''
diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
index fab59b2525a5..751c664e0982 100644
--- a/nixos/modules/virtualisation/virtualbox-image.nix
+++ b/nixos/modules/virtualisation/virtualbox-image.nix
@@ -36,10 +36,14 @@ in {
           }
         '';
 
+      outputs = [ "out" "vdi" ];
+
       postVM =
         ''
+          mkdir -p $vdi
+
           echo "creating VirtualBox disk image..."
-          ${pkgs.vmTools.qemu}/bin/qemu-img convert -f raw -O vdi $diskImage disk.vdi
+          ${pkgs.vmTools.qemu}/bin/qemu-img convert -f raw -O vdi $diskImage $vdi/disk.vdi
           rm $diskImage
 
           echo "creating VirtualBox VM..."
@@ -57,7 +61,7 @@ in {
             --usb on --mouse usbtablet
           VBoxManage storagectl "$vmName" --name SATA --add sata --portcount 4 --bootable on --hostiocache on
           VBoxManage storageattach "$vmName" --storagectl SATA --port 0 --device 0 --type hdd \
-            --medium disk.vdi
+            --medium $vdi/disk.vdi
 
           echo "exporting VirtualBox VM..."
           mkdir -p $out
