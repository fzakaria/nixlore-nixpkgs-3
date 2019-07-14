From: "Christian Wills" <cwills.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add modprobe config options for stage 1 (initrd)
Date: Sun, 14 Jul 2019 17:53:35 +0000
Message-ID: <64737.patch.95aaab683ed5@nixpkgs.nixlore.dev>
In-Reply-To: <64737@nixpkgs.nixlore.dev>
References: <64737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64737/commits/95aaab683ed5c047b548100081bcdf7f334e7c83
X-GitHub-Login: ChrisWills
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1.nix | 35 +++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 788e3f4a2ab1..330014908a02 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -311,6 +311,15 @@ let
             '';
           symlink = "/etc/modprobe.d/ubuntu.conf";
         }
+
+        { object = pkgs.writeText "nixos.conf"
+	  ''
+            ${flip concatMapStrings config.boot.initrd.blacklistedKernelModules (name: '' blacklist ${name} '')}
+            ${config.boot.initrd.extraModprobeConfig}
+          '';
+          symlink = "/etc/modprobe.d/nixos.conf";
+        }
+
         { object = pkgs.kmod-debian-aliases;
           symlink = "/etc/modprobe.d/debian.conf";
         }
@@ -389,6 +398,32 @@ in
       '';
     };
 
+    boot.initrd.blacklistedKernelModules = mkOption {
+      type = types.listOf types.str;
+      default = [];
+      example = [ "cirrusfb" "i2c_piix4" ];
+      description = ''
+        List of names of kernel modules that should not be loaded
+        automatically by the hardware probing code in stage 1.
+      '';
+    };
+
+    boot.initrd.extraModprobeConfig = mkOption {
+      default = "";
+      example =
+        ''
+          options parport_pc io=0x378 irq=7 dma=1
+        '';
+      description = ''
+        Any additional configuration to be appended to the generated
+        <filename>modprobe.conf</filename> in stage 1.  This is
+        typically used to specify module options.  See
+        <citerefentry><refentrytitle>modprobe.conf</refentrytitle>
+        <manvolnum>5</manvolnum></citerefentry> for details.
+      '';
+      type = types.lines;
+    };
+
     boot.initrd.checkJournalingFS = mkOption {
       default = true;
       type = types.bool;
