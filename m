From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrome-gnome-shell doesn't work in 17.09
Date: Mon, 29 Jan 2018 17:42:35 +0000
Message-ID: <34184.c361325566@nixpkgs.nixlore.dev>
In-Reply-To: <34184@nixpkgs.nixlore.dev>
References: <34184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34184#issuecomment-361325566
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Unfortunately, that isn't working for me.

I added `<unstable>` by running `sudo nix-channel --add https://nixos.org/channels/nixos-unstable unstable` and ran `sudo nix-channel --update`.

I then put your code snippet into `/etc/nixos/configuration.nix` (merging the `imports` with the existing one that contains just `./hardware-configuration.nix`) and ran `nixos-rebuild build`.

It says, _undefined variable ‘unstable’_ for the two places it's used in `/etc/nixos/configuration.nix`.

I'm also thinking that this part must be wrong:
```nix
{
  imports = [
    <unstable/nixos/modules/services/desktops/gnome3/chrome-gnome-shell.nix>
  ];
}
```
because that would merge `chrome-gnome-shell.nix` (a package) with `./hardware-configuration.nix` (a NixOS configuration).

I've fiddled around with this a bit but haven't been able to make it work yet. If you have any further pointers, I'd appreciate it.

Currently, I have:
```nix
{ config, pkgs, options, ... }:

let
  unstable = import <unstable>;
in
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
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
It fails with:
```
$ nixos-rebuild build
building Nix...
building the system configuration...
error: The option `services.gnome3.chrome-gnome-shell' defined in `/etc/nixos/configuration.nix' does not exist.
```
