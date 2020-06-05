From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.grub.configurationName unused?
Date: Fri, 05 Jun 2020 07:02:56 +0000
Message-ID: <15416.c639298270@nixpkgs.nixlore.dev>
In-Reply-To: <15416@nixpkgs.nixlore.dev>
References: <15416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15416#issuecomment-639298270
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still does not work. In my Grub boot menu the entries are still named "*NixOS* - Default" and so on instead of "*Kirbix* - Default".

This is my boot loader config:

```nix
{ config, pkgs, ... }:

{
  # [...] #

  boot.loader = {
    timeout = 1;
    efi = {
      canTouchEfiVariables = true;
      efiSysMountPoint = "/boot/efi";
    };
    grub = {
      enable = true;
      version = 2;
      device = "nodev";
      efiSupport = true;
      efiInstallAsRemovable = false;
      memtest86.enable = true;
      backgroundColor = "#000000";
      splashImage = ./res/nixos-boot-background-scaled.png;
      configurationName = "Kirbix";
      # Get gfxmodes from the grub cli with `videoinfo`
      gfxmodeEfi = "1280x1024";
      enableCryptodisk = true;
      extraInitrd = /boot/initrd.keys.gz;
    };
  };
    
  # [...] #
 
}
```
