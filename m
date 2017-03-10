From: "fdietze" <fdietze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Fri, 10 Mar 2017 11:59:54 +0000
Message-ID: <22014.c285651855@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-285651855
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried it again:
- downloaded latest armv7 image, still had to copy missing dtb files to boot partition
- It still boots to a black screen.
- copied my public key into /root/.ssh/authorized_keys, bootet pi, blindly typed `systemctl start sshd`
I tried to include the suggestions from this thread into my configuration.nix:
```python
{ config, pkgs, lib, ... }:
 {

   # NixOS wants to enable GRUB by default
   boot.loader.grub.enable = false;
   # Enables the generation of /boot/extlinux/extlinux.conf
   boot.loader.generic-extlinux-compatible.enable = false;
   boot.loader.raspberryPi.enable = true;
   boot.loader.raspberryPi.version = 3;
   boot.extraKernelParams = [ "nomodeset" ]; # doesn't have any effect
 
   boot.kernelPackages = pkgs.linuxPackages_rpi;
 
   nixpkgs.config = {
    #platform = pkgs.platforms.raspberrypi2; # would produce infinite recursion?!
    allowUnfree = true;
  };

   # Manual doesn't currently evaluate on ARM
   services.nixosManual.enable = false;
 
   nix.binaryCaches = lib.mkForce [ "http://nixos-arm.dezgeg.me/channel" ];
   nix.binaryCachePublicKeys = [ "nixos-arm.dezgeg.me-1:xBaUKS3n17BZPKeyxL4JfbTqECsT+ysbDJz29kLFRW0=%" ];
 
   # File systems configuration for using the installer's partition layout
   fileSystems = {
     "/boot" = {
       device = "/dev/disk/by-label/NIXOS_BOOT";
       fsType = "vfat";
     };
     "/" = {
       device = "/dev/disk/by-label/NIXOS_SD";
       fsType = "ext4";
     };
   };


   environment.systemPackages = [ pkgs.vim ];
   services.sshd.enable = true;
   users.extraUsers.root.openssh.authorizedKeys.keys =
	   [ "ssh-rsa ..." ];
 }
```

then run:
```bash
nixos-rebuild switch --fast --option binary-caches http://nixos-arm.dezgeg.me/channel --option binary-cache-public-keys nixos-arm.dezgeg.me-1:xBaUKS3n17BZPKeyxL4JfbTqECsT+ysbDJz29kLFRW0=%
```
and rebooted.

Still black screen after reboot and ssh service does not start automatically (I can still blindly start it via keyboard). How can I know if it worked? Any suggestions?
