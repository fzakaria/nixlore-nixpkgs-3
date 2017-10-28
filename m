From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] uboot: Add ubootMicrozed expression
Date: Sat, 28 Oct 2017 00:07:20 +0000
Message-ID: <30882.patch.c1e8f0d6c860@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/c1e8f0d6c860da118b2dbb18c15d578931998e2a
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix     | 6 ++++++
 pkgs/top-level/all-packages.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index f3ee3937ff8c..f754b4d2a644 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -201,4 +201,10 @@ in rec {
     targetPlatforms = ["armv7l-linux"];
     filesToInstall = ["u-boot.img" "SPL"];
   };
+
+  ubootMicrozed = buildUBoot rec {
+    defconfig = "zynq_microzed_defconfig";
+    targetPlatforms = ["armv7l-linux"];
+    filesToInstall = ["u-boot.elf"];
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 37c3e667637e..8db76d6f77e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13772,6 +13772,7 @@ with pkgs;
     ubootRaspberryPi3_64bit
     ubootUtilite
     ubootWandboard
+    ubootMicrozed
     ;
 
   # Non-upstream U-Boots:
