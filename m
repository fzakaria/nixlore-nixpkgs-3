From: "setaphyte" <setaphyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM starts slowly when noto-fonts-cjk is installed
Date: Sun, 31 Jan 2016 15:21:06 +0000
Message-ID: <12648.c177520990@nixpkgs.nixlore.dev>
In-Reply-To: <12648@nixpkgs.nixlore.dev>
References: <12648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12648#issuecomment-177520990
X-GitHub-Login: setaphyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar @lethalman The problem happens on baremetal using this config:

```
{ config, pkgs, ... }:

{
  imports = [
    /etc/nixos/hardware-configuration.nix
  ];

  # Use the gummiboot efi boot loader.
  boot.loader.gummiboot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  services.xserver = {
    enable = true;
    displayManager.gdm.enable = true;
    displayManager.gdm.debug = true;
  };

  users.extraUsers.alec = {
    isNormalUser = true;
    uid = 1000;
    home = "/home/alec";
    extraGroups = [ "wheel" "systemd-journal" ];
  };
}
```
