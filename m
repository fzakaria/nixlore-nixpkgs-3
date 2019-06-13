From: =?utf-8?q?Nils_ANDR=C3=89-CHANG?= <nils.andre.chang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix bug. Replace networking.enableIntel2200BGFirmware
Date: Thu, 13 Jun 2019 16:14:42 +0000
Message-ID: <63091.patch.78b9d888dcb1@nixpkgs.nixlore.dev>
In-Reply-To: <63091@nixpkgs.nixlore.dev>
References: <63091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63091/commits/78b9d888dcb1a17ad99c4a2bcf469936c0e5a895
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-generate-config.pl | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 0ccdac30d915..5fe15aa9244c 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -189,12 +189,12 @@ sub pciCheck {
     # Can't rely on $module here, since the module may not be loaded
     # due to missing firmware.  Ideally we would check modules.pcimap
     # here.
-    push @attrs, "networking.enableIntel2200BGFirmware = true;" if
+    push @attrs, "hardware.enableRedistributableFirmware = true;" if
         $vendor eq "0x8086" &&
         ($device eq "0x1043" || $device eq "0x104f" || $device eq "0x4220" ||
          $device eq "0x4221" || $device eq "0x4223" || $device eq "0x4224");
 
-    push @attrs, "networking.enableIntel3945ABGFirmware = true;" if
+    push @attrs, "hardware.enableRedistributableFirmware = true;" if
         $vendor eq "0x8086" &&
         ($device eq "0x4229" || $device eq "0x4230" ||
          $device eq "0x4222" || $device eq "0x4227");
