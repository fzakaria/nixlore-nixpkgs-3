From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] WIP : Removes useless build flag. (to squash)
Date: Mon, 11 Dec 2017 02:14:33 +0000
Message-ID: <32553.patch.43d86e717af7@nixpkgs.nixlore.dev>
In-Reply-To: <32553@nixpkgs.nixlore.dev>
References: <32553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32553/commits/43d86e717af789b5512bf4dc5cf48e3ece7a3918
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `CONFIG_DEFAULT_DEVICE_TREE` config is used to build
the name of the device tree that is loaded by u-boot.
This makes this config config file redundant (and unused).

The generated u-boot file is the same, once built.
---
 pkgs/misc/uboot/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index c5b8e5b470fd..680e5ae6d8c9 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -154,7 +154,6 @@ in rec {
     defconfig = "sopine_baseboard_defconfig";
     targetPlatforms = ["aarch64-linux"];
     BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";
-    buildFlags = "DEVICE_TREE=sun50i-a64-sopine-baseboard";
     filesToInstall = ["spl/sunxi-spl.bin" "u-boot.itb"];
   };
 
