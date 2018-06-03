From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opengl:/run/opengl-driver/lib/dri directory not generated
Date: Sun, 03 Jun 2018 12:20:28 +0000
Message-ID: <41392.c394158480@nixpkgs.nixlore.dev>
In-Reply-To: <41392@nixpkgs.nixlore.dev>
References: <41392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41392#issuecomment-394158480
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of my `/etc/nixos/configuration.nix`:
```
{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  ...
  hardware.pulseaudio.enable = true;
  hardware.bluetooth.enable=true;
...
  services={
    ...
    xserver={
      enable = true;
      layout = "it";
      displayManager.sddm.enable = true;
      displayManager.sddm.autoLogin={
        enable=true;
        user="pasquale";
      };
      desktopManager.plasma5.enable = true;
      libinput.enable=true;
      videoDrivers = ["intel" "nvidia" ];
    };
  };
  powerManagement.cpuFreqGovernor = "ondemand";
  hardware.bumblebee.enable=true;
  hardware.opengl.enable=true;
  nixpkgs.config.allowUnfree = true;
  hardware.opengl.driSupport32Bit = true;
  ...
}
```
