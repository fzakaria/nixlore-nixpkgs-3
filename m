From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools doesn't enable display autoscaling on Wayland
Date: Fri, 22 Jul 2022 08:33:51 +0000
Message-ID: <45751.c1192324221@nixpkgs.nixlore.dev>
In-Reply-To: <45751@nixpkgs.nixlore.dev>
References: <45751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45751#issuecomment-1192324221
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to work for me (image stretched instead of resolution being updated). I have 3D acceleration enabled and use greetd, not sure if they matter.

My configuration.nix:
```nix
{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  virtualisation.vmware.guest.enable = true;
  networking.useDHCP = false;
  networking.interfaces.ens33.useDHCP = true;

  programs.sway.enable = true;
  services.greetd = let
    swayRunner = pkgs.writeShellScript "sway" ''
      export XDG_SESSION_TYPE=wayland
      export XDG_SESSION_DESKTOP=sway
      export XDG_CURRENT_DESKTOP=sway
      export WLR_NO_HARDWARE_CURSORS=1
      ${pkgs.sway}/bin/sway
    '';
  in {
    enable = true;
    settings = rec {
      initial_session = {
        command = swayRunner;
        user = "name";
      };
      default_session = initial_session;
    };
  };

  users.mutableUsers = false;
  users.users.name = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    hashedPassword = "<password>";
  };

  system.stateVersion = "22.11";
}
```
nix-channel --list
```
nixos https://nixos.org/channels/nixos-unstable
```
