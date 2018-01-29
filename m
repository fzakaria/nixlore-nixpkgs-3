From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrome-gnome-shell doesn't work in 17.09
Date: Mon, 29 Jan 2018 20:18:02 +0000
Message-ID: <34184.c361372876@nixpkgs.nixlore.dev>
In-Reply-To: <34184@nixpkgs.nixlore.dev>
References: <34184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34184#issuecomment-361372876
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to build a profile, with the following configuration:
```nix
{ config, pkgs, options, ... }:

let
  unstable = import <unstable> {};
in
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      <unstable/nixos/modules/services/desktops/gnome3/chrome-gnome-shell.nix>
    ];

  # Disable the module from the default channel
  disabledModules = [ "desktops/gnome3/chrome-gnome-shell.nix" ];

  services.gnome3.chrome-gnome-shell.enable = true;

  nixpkgs.config.firefox.enableGnomeExtensions = true;

  nixpkgs.config.packageOverrides = super: {
    firefox = unstable.firefox;

    # Not sure if this is necessary, or the module picks up the package from the channel
    chrome-gnome-shell = unstable.chrome-gnome-shell;
  };

  # ...
}
```
but the web page still says, "native host connector is not detected". Building the profile brought in a lot of gnome and GTK stuff, so it does seem to be using things from unstable. I started firefox from the command line, using an empty profile with just the GNOME Shell integration extension installed.

Thanks for your help with this, but I'm going to put it on hold for now. Hopefully it'll work for me in 18.03.
