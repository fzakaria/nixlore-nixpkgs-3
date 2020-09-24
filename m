From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrdp server missing KDE option
Date: Thu, 24 Sep 2020 11:58:21 +0000
Message-ID: <57717.c698297970@nixpkgs.nixlore.dev>
In-Reply-To: <57717@nixpkgs.nixlore.dev>
References: <57717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57717#issuecomment-698297970
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get KDE+xrdp working!
I have it working on NixOS on AWS. Here is my configuration.nix:
```nix
{ config, pkgs, ... }:
{
  imports = [ <nixpkgs/nixos/modules/virtualisation/amazon-image.nix> ];
  ec2.hvm = true;
  time.timeZone = "Pacific/Auckland";
   users.users.daniel = {
     isNormalUser = true;
     extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
   };

  environment.systemPackages = with pkgs; [
      plasma-desktop
      sddm
  ];

  services.udisks2.enable = pkgs.lib.mkForce true; # Necessary to override this from amazon-image.nix because it is set to true as a part of KDE
  services.xserver.enable = true;
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;


  services.xrdp.enable = true;
  services.xrdp.defaultWindowManager = "startplasma-x11";
  networking.firewall.allowedTCPPorts = [ 3389 ];
  
}
```
[This](https://git.sene.ovh/victor/nixos-config/src/commit/918456cea417fee8023d35bc679543ea565f3c8b/systems/SENLTP-VIC01/configuration.nix?lang=de-DE) and [this](https://www.reddit.com/r/kde/comments/div2vq/apparently_startkde_changed_to_startplasmax11_and/) turned out to be the most useful while figuring this out.

Note: weirdly, when "share clipboard" is on (using Microsoft Remote Desktop on MacOS) it fails to connect successfully.
