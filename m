From: "alexandergall" <alexandergall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cloud-init: 0.7.6 -> 0.7.9 + module improvements
Date: Fri, 21 Apr 2017 14:13:48 +0000
Message-ID: <23024.c296201935@nixpkgs.nixlore.dev>
In-Reply-To: <23024@nixpkgs.nixlore.dev>
References: <23024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23024#issuecomment-296201935
X-GitHub-Login: alexandergall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While you're at it, can you please add
```
# Usage:
# $ NIX_PATH=`pwd`:nixos-config=`pwd`/nixpkgs/nixos/modules/virtualisation/cloud-image.nix nix-build '<nixpkgs/nixos>' -A config.system.build.cloudImage

{ config, lib, pkgs, ... }:

with lib;

{
  system.build.cloudImage = import ../../lib/make-disk-image.nix {
    inherit pkgs lib config;
    partitioned = true;
    diskSize = 1 * 1024;
    configFile = pkgs.writeText "configuration.nix"
      ''
        { config, lib, pkgs, ... }:

        with lib;

        {
          imports = [ <nixpkgs/nixos/modules/virtualisation/cloud-image.nix> ];
        }
      '';
  };

  imports = [ ../profiles/qemu-guest.nix ];

  fileSystems."/".device = "/dev/disk/by-label/nixos";

  boot = {
    kernelParams = [ "console=ttyS0" ];
    loader.grub.device = "/dev/vda";
    loader.timeout = 0;
   };
          
   services.openssh.enable = true;
   services.openssh.permitRootLogin = "without-password";

   users.extraUsers.nixos = {
     isNormalUser = true;
   };
          
   security.sudo.extraConfig = ''
     nixos ALL=(ALL:ALL) NOPASSWD: ALL
   '';
          
   services.cloud-init.enable = true;
}
```
as `nixos/modules/virtualisation/cloud-image.nix`? That's what I use to create a disk image. This also creates the user `nixos`. I suggest to use that as the default via
```
system_info:
  distro: nixos
  default_user:
    name: nixos

  users:
    - default

  disable_root: true
```
That's what cloud images usually do (e.g. Ubuntu has the user `ubuntu` and a login attempt for `root` will tell you what to do).
