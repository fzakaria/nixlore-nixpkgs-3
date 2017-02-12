From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub.cfg not updated
Date: Sun, 12 Feb 2017 19:37:54 +0000
Message-ID: <22709.c279242396@nixpkgs.nixlore.dev>
In-Reply-To: <22709@nixpkgs.nixlore.dev>
References: <22709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22709#issuecomment-279242396
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Here’s a patch for xen-domU.nix with the changes I applied:

    diff -u /nix/store/3n177nfmq099mmq7d483hy83dk39914a-modules/virtualisation/xen-domU.nix xen.nix
    --- /nix/store/3n177nfmq099mmq7d483hy83dk39914a-modules/virtualisation/xen-domU.nix     1970-01-01 01:00:01.000000000 +0100
    +++ xen.nix     2017-02-12 20:36:31.362001285 +0100
    @@ -3,11 +3,8 @@
     { config, pkgs, ... }:
     
     {
    -  # We're being booted using pv-grub, which means that we need to
    -  # generate a GRUB 1 menu without actually installing GRUB.
    -  boot.loader.grub.version = 1;
    +  boot.loader.grub.version = 2;
       boot.loader.grub.device = "nodev";
    -  boot.loader.grub.extraPerEntryConfig = "root (hd0)";
     
       boot.initrd.kernelModules =
         [ "xen-blkfront" "xen-tpmfront" "xen-kbdfront" "xen-fbfront"

The bit about “pv-grub” not being able to handle Grub 2 seems
out of date: https://wiki.xen.org/wiki/PvGrub2
