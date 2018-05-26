From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uboot: add support for the Raspberry Pi Zero W
Date: Sat, 26 May 2018 02:16:14 +0000
Message-ID: <41091.patch.f6b04eec1dcb@nixpkgs.nixlore.dev>
In-Reply-To: <41091@nixpkgs.nixlore.dev>
References: <41091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41091/commits/f6b04eec1dcb0b1f36834efc32810f40497c352a
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix     | 6 ++++++
 pkgs/top-level/all-packages.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 4cf1748bad44..a7ccd6dae834 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -200,6 +200,12 @@ in rec {
     filesToInstall = ["u-boot.bin"];
   };
 
+  ubootRaspberryPiZeroW = buildUBoot rec {
+    defconfig = "rpi_0_w_defconfig";
+    extraMeta.platforms = ["armv6l-linux"];
+    filesToInstall = ["u-boot.bin"];
+  };
+
   ubootRaspberryPi2 = buildUBoot rec {
     defconfig = "rpi_2_defconfig";
     extraMeta.platforms = ["armv7l-linux"];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 64cdad2282bb..d87bb1e57dd3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14155,6 +14155,7 @@ with pkgs;
     ubootQemuAarch64
     ubootQemuArm
     ubootRaspberryPi
+    ubootRaspberryPiZeroW
     ubootRaspberryPi2
     ubootRaspberryPi3_32bit
     ubootRaspberryPi3_64bit
