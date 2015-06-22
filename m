From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vbox module: add option to configure the VM before export
Date: Mon, 22 Jun 2015 16:37:32 +0000
Message-ID: <8462.patch.566ed6e8fd07@nixpkgs.nixlore.dev>
In-Reply-To: <8462@nixpkgs.nixlore.dev>
References: <8462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8462/commits/566ed6e8fd07cd99ff08b1cc3e263d87beb8f354
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/virtualbox-image.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
index a1093386783f..3e1429faa14a 100644
--- a/nixos/modules/virtualisation/virtualbox-image.nix
+++ b/nixos/modules/virtualisation/virtualbox-image.nix
@@ -27,6 +27,15 @@ in {
           the created image.
         '';
       };
+      preExportOVAHook = mkOption {
+        type = types.lines;
+        default = "";
+        example = ''VBoxManage modifyvm "$vmName" --natpf1 app,tcp,,22,,22'';
+        description = ''
+          Additional commands to run when creating the Virtualbox VM. These
+          will run just before exporting it to the OVA format.
+        '';
+      };
     };
   };
 
@@ -128,6 +137,7 @@ in {
         VBoxManage storagectl "$vmName" --name SATA --add sata --portcount 4 --bootable on --hostiocache on
         VBoxManage storageattach "$vmName" --storagectl SATA --port 0 --device 0 --type hdd \
           --medium ${config.system.build.virtualBoxImage}/disk.vdi
+        ${config.virtualbox.preExportOVAHook}
   
         echo "exporting VirtualBox VM..."
         mkdir -p $out
