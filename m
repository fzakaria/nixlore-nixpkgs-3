From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ARM SD card image expressions
Date: Sat, 25 Jul 2015 21:32:17 +0000
Message-ID: <8978.c124898799@nixpkgs.nixlore.dev>
In-Reply-To: <8978@nixpkgs.nixlore.dev>
References: <8978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8978#issuecomment-124898799
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I squashed in this and added a fix for the `/nix/store/hclz1k77i74av9ph4ymwsklj5bhkp3ww-extlinux-conf-builder.sh: line 121: cd: /nix/var/nix/profiles: No such file or directory` issue.

```
diff --git nixos/modules/installer/cd-dvd/sd-image-armv7l-multiplatform.nix nixos/modules/installer/cd-dvd/sd-image-armv7l-multiplatform.nix
index 12b4c84..0ca57a4 100644
--- nixos/modules/installer/cd-dvd/sd-image-armv7l-multiplatform.nix
+++ nixos/modules/installer/cd-dvd/sd-image-armv7l-multiplatform.nix
@@ -13,10 +13,17 @@ in
     ./sd-image.nix
   ];

+  assertions = lib.singleton {
+    assertion = pkgs.stdenv.system == "armv7l-linux";
+    message = "sd-image-armv7l-multiplatform.nix can be only built natively on ARMv7; " +
+      "it cannot be cross compiled";
+  };
+
   boot.loader.grub.enable = false;
   boot.loader.generic-extlinux-compatible.enable = true;

-  boot.kernelPackages = pkgs.linuxPackages_testing; # FIXME: change this to linuxPackages_latest once v4.2 is out
+  # FIXME: change this to linuxPackages_latest once v4.2 is out
+  boot.kernelPackages = pkgs.linuxPackages_testing;
   boot.kernelParams = ["console=ttyS0,115200n8" "console=ttyAMA0,115200n8" "console=tty0"];

   # FIXME: fix manual evaluation on ARM
diff --git nixos/modules/installer/cd-dvd/sd-image-raspberrypi.nix nixos/modules/installer/cd-dvd/sd-image-raspberrypi.nix
index 35cc8be..199a252 100644
--- nixos/modules/installer/cd-dvd/sd-image-raspberrypi.nix
+++ nixos/modules/installer/cd-dvd/sd-image-raspberrypi.nix
@@ -13,6 +13,12 @@ in
     ./sd-image.nix
   ];

+  assertions = lib.singleton {
+    assertion = pkgs.stdenv.system == "armv6l-linux";
+    message = "sd-image-raspberrypi.nix can be only built natively on ARMv6; " +
+      "it cannot be cross compiled";
+  };
+
   # Needed by RPi firmware
   nixpkgs.config.allowUnfree = true;

```
