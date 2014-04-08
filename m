From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix some USB keyboards not working in initrd shell
Date: Tue, 08 Apr 2014 13:47:26 +0000
Message-ID: <2169.patch.fd66ab41dda6@nixpkgs.nixlore.dev>
In-Reply-To: <2169@nixpkgs.nixlore.dev>
References: <2169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2169/commits/fd66ab41dda6b2efca1ba9b9af9d072d8af50e91
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/tools/nixos-generate-config.pl  | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index da1d26882772..f16153e70e90 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -196,6 +196,30 @@ sub usbCheck {
             )
         {
             push @initrdAvailableKernelModules, $module;
+        } else {
+            my $vendor = read_file "$path/../idVendor"; chomp $vendor;
+            my $product = read_file "$path/../idProduct"; chomp $product;
+
+            if ($vendor eq "046d" && ($product eq "c52b" || $product eq "c53b")) {
+                # Logitech Unifying receiver
+                push @initrdAvailableKernelModules, "usbhid";
+                push @initrdAvailableKernelModules, "hid_logitech_dj";
+            }
+            if ($vendor eq "17ef" && $product eq "6009") {
+                # Lenovo ThinkPad USB Keyboard with TrackPoint
+                push @initrdAvailableKernelModules, "usbhid";
+                push @initrdAvailableKernelModules, "hid_lenovo_tpkbd";
+            }
+            if ($vendor eq "1e7d" &&
+                ($product == "30d4" || $product == "319c" || $product == "3264" || $product == "2ced" ||
+                 $product == "2d51" || $product == "2dbe" || $product == "2db4" || $product == "2e22" ||
+                 $product == "2d50" || $product == "2c2e" || $product == "2c24" || $product == "2cf6" ||
+                 $product == "3138" || $product == "31ce" || $product == "3232" || $product == "2d5a" ))
+            {
+                # Roccat
+                push @initrdAvailableKernelModules, "usbhid";
+                push @initrdAvailableKernelModules, "hid_roccat";
+            }
         }
     }
 }
