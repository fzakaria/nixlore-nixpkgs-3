From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland cannot be started if it is already running
Date: Fri, 25 Sep 2020 14:06:08 +0000
Message-ID: <87895.c698949265@nixpkgs.nixlore.dev>
In-Reply-To: <87895@nixpkgs.nixlore.dev>
References: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-698949265
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, in an attempt to recreate my issue, i made a minimal setup that doesn't have this issue

minimal config, works
```
{ config, pkgs, ... }:

{

  virtualisation.memorySize = 2048;

  environment.systemPackages = with pkgs; [
    firefox-wayland
  ];

  services.xserver = {
    enable = true;
    layout = "dvorak,us";
    xkbVariant = "dvorak";
    xkbOptions = "grp:shifts_toggle,lv3:ralt_switch,compose:ralt";

    displayManager.defaultSession = "sway";
  };

  programs = {
    sway = {
      enable = true;
      extraPackages = with pkgs; [
        # defining something here removes the defaults?

        # legacy
        dmenu
        xwayland

        # wayland native
        swaylock swayidle
        bemenu
        alacritty
      ];
    };
  };

  users.users.evils = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    password = "insecure";
  };

  system.stateVersion = "21.03"; # Did you read the comment?
}
```
build with `nix-build nixos --arg configuration ./configuration.nix -A vmWithBootLoader` in a local checkout of `nixos-unstable`
running `xdg-open https://nixos.org` twice results in 2 open tabs in firefox

i haven't been able to log in when building the vm based on my actual config (password incorrect, even if i reuse the above user config verbatim)
