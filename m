From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing WiFi driver while installing NixOS 16.03 on my Mac Mini 7,1
Date: Thu, 24 Dec 2020 09:26:31 +0000
Message-ID: <15162.c750821642@nixpkgs.nixlore.dev>
In-Reply-To: <15162@nixpkgs.nixlore.dev>
References: <15162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15162#issuecomment-750821642
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The links to iso's no longer work, but this is how I build one from an existing NixOs installation:

```bash
# Clone nixpkgs repo
$ git clone https://github.com/NixOS/nixpkgs.git && cd nixpkgs

# Checkout the target channel (nixos-unstable in my case)
$ git switch nixos-unstable

# Apply the following patch
$ git diff
diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index 19f821ae17f..c12866466da 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -3,7 +3,7 @@
 # enabled in the initrd.  Its primary use is in the NixOS installation
 # CDs.
 
-{ ... }:
+{ config, ... }:
 
 {
 
@@ -51,6 +51,10 @@
   # Include lots of firmware.
   hardware.enableRedistributableFirmware = true;
 
+  boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];
+  boot.kernelModules = [ "wl" ];
+  nixpkgs.config.allowUnfree = true;
+
   imports =
     [ ../hardware/network/zydas-zd1211.nix ];

# build the image
$ cd nixos
$ nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix default.nix

# Write iso to the USB stick
$ cat ./result/iso/nixos-21.03.git.ff8a3c75b9aM-x86_64-linux.iso > /dev/sdb
```
