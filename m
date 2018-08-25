From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Sat, 25 Aug 2018 19:54:06 +0000
Message-ID: <45345.c415992732@nixpkgs.nixlore.dev>
In-Reply-To: <45345@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#issuecomment-415992732
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~There may be an issue with the configuration names.~~

Given this option in the root configuration: `boot.loader.grub.configurationName = "HI THERE ♥";`, the default configuration is named `Default` (instead of the expected `HI THERE ♥`); the child configuration are named as expected. **Though, now that I am re-reading, this may come from the fact that the default configuration (already) was always named "NixOS - Default"** and this is not really relevant; though the behaviour is surprising.

`configuration.nix`
```
{ config, pkgs, lib, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = false;
  boot.loader.grub = {
    efiSupport = true;
    efiInstallAsRemovable = true;
  };

  users.users.root.initialHashedPassword = "";
  users.users.alice =
  { isNormalUser = true;
    home = "/home/alice";
    description = "Alice Foobar";
    extraGroups = [ "wheel" "networkmanager" ];
    initialHashedPassword = "";
  };
  services.mingetty.autologinUser = "root";
  system.stateVersion = "18.09";

  boot.loader.grub.configurationName = "HI THERE ♥";
  nesting.clone = [
    {
      boot.loader.grub.configurationName = lib.mkForce "Other";

      environment.etc = {
        "gitconfig".text = "
        [core]
        gitproxy = none for work.com
        ";
      };
    }
    {
      #boot.loader.grub.configurationName = lib.mkForce "Otter";
    }
    {
      #boot.loader.grub.configurationName = lib.mkForce "Utter nonsense";
    }

    # Verifying ordering
    {
      #boot.loader.grub.configurationName = lib.mkForce "1";
    }
    {
      #boot.loader.grub.configurationName = lib.mkForce "3";
    }
    {
      #boot.loader.grub.configurationName = lib.mkForce "2";
    }
  ];

  virtualisation.useEFIBoot = true;
}
```
![image](https://user-images.githubusercontent.com/132835/44621933-1e728480-a87d-11e8-8b4a-5844bba4f0ec.png)

This is somewhat confusing since the configuration in your example is using the name "Default", making this seem like an issue. Let's make a note that this needs to be fixed *in another PR, in another time*, otherwise it's going to *feel* weird for the end-users of child configurations. Also keeping this now irrelevant comment up to document this for other testers :).
