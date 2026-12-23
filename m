From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/xpadneo: enable udev rules
Date: Wed, 23 Dec 2026 23:18:40 +0000
Message-ID: <606692.patch.49b56f9a4040@nixpkgs.nixlore.dev>
In-Reply-To: <606692@nixpkgs.nixlore.dev>
References: <606692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606692/commits/49b56f9a4040fea3c03b4168ddd5b2f4ae115a06
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/xpadneo.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/hardware/xpadneo.nix b/nixos/modules/hardware/xpadneo.nix
index f2cddd360c77..7d4478da232d 100644
--- a/nixos/modules/hardware/xpadneo.nix
+++ b/nixos/modules/hardware/xpadneo.nix
@@ -97,6 +97,16 @@ in
         for available parameters and their values.
       '';
     };
+
+    udevRules.enable = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      example = false;
+      description = ''
+        Whether to install the udev rules of xpadneo. They hide the raw HID device
+        of supported controllers, because programs such as Steam misread it.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -126,6 +136,8 @@ in
     };
 
     hardware.bluetooth.enable = true;
+
+    services.udev.packages = lib.mkIf cfg.udevRules.enable [ config.boot.kernelPackages.xpadneo ];
   };
 
   meta = {
