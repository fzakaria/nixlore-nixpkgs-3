From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installing VirtualBox from unstable
Date: Tue, 15 May 2018 21:35:34 +0000
Message-ID: <35440.c389321234@nixpkgs.nixlore.dev>
In-Reply-To: <35440@nixpkgs.nixlore.dev>
References: <35440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35440#issuecomment-389321234
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Actually that shouldn't be needed. The override should do this for us.

This config hopefully would work:

```
{ config, pkgs, ... }:

let
  unstable = import
    (fetchTarball
      https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz) {};
in
{
  imports =
    [ # Include the results of the hardware scan.
      /etc/nixos/hardware-configuration.nix
    ];

  nixpkgs.config =
    {
      packageOverrides = pkgs: {
        virtualbox = unstable.virtualbox.override {
          inherit (config.boot) kernel;
        };
      };

      # Make sure that the Virtualbox Oracle Extensions are installed.
      virtualbox = {
        enableExtensionPack = true;
      };

      # Make sure that unfree packages are available.
      allowUnfree = true;
    };

  # Enable virtualbox.
  virtualisation.virtualbox.host.enable = true;

  system.stateVersion = "17.09";
}
```
