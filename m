From: "Grraahaam" <Grraahaam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos: add environment.gnome3.enableExtensions
Date: Fri, 06 Dec 2024 13:13:59 +0000
Message-ID: <46433.c2523232527@nixpkgs.nixlore.dev>
In-Reply-To: <46433@nixpkgs.nixlore.dev>
References: <46433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46433#issuecomment-2523232527
X-GitHub-Login: Grraahaam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to update this thread if ever someone is looking for some answers. As mentioned above, the [`dconf`](https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=programs.dconf) module is now available. 

Here's an example on how to [install](https://github.com/Electrostasy/dots/blob/bc094318f7729b003e509c5cf31508534a792a0b/profiles/gnome/extensions.nix#L4-L10) and [enable](https://github.com/Electrostasy/dots/blob/bc094318f7729b003e509c5cf31508534a792a0b/profiles/gnome/extensions.nix#L23-L35) gnome extensions directly with the `dconf` module (thanks @Electrostasy) :

```nix
{ config, pkgs, lib, ... }:

{
  environment.systemPackages = with pkgs.gnomeExtensions; [
    blur-my-shell
    desktop-cube
    native-window-placement
    panel-date-format
    tiling-shell
    unblank
    user-themes
    system-monitor
  ];

  programs.dconf.profiles.user.databases = [{
    settings = with lib.gvariant; {
      "org/gnome/shell".enabled-extensions =
        builtins.map
          (x: x.extensionUuid)
          (lib.filter (p: p ? extensionUuid) config.environment.systemPackages);
    };
  }];
}
```

Additionally here's a [fix](https://github.com/Electrostasy/dots/blob/1c0b6f345e138a796a8c9f0f4c1cd76864dd9a53/profiles/common/fixes.nix#L39-L52) to make it work without having to reboot (logout/in only), again thanks @Electrostasy!
```nix
  # Normally, when dconf changes are made to the `user` profile, the user will
  # need to log out and log in again for the changes to be applied. However,
  # in NixOS, this is not sufficient for some cases (automatically enabling
  # extensions), because on a live system, the /etc/dconf path is not updated
  # to the new database on activation. This restores the intended behaviour.
  system.activationScripts.update-dconf-path = lib.mkIf config.programs.dconf.enable {
    text = ''
      dconf_nix_path='${config.environment.etc.dconf.source}'
      if ! [[ /etc/dconf -ef "$dconf_nix_path" ]]; then
        ln -sf "$dconf_nix_path" /etc/dconf
        dconf update /etc/dconf
      fi
    '';
  };
```

> [!NOTE]
> If your extensions aren't enabled, run `dconf reset /org/gnome/shell/disabled-extensions` and `dconf reset /org/gnome/shell/enabled-extensions`, to make sure `dconf` follows what's in your config

Since we can enable extensions that way (and through [home-manager](https://github.com/NixOS/nixpkgs/pull/46433#issuecomment-2440041987)), is this PR still relevant? @bjornfor @jtojnar

Discussed [here](https://discourse.nixos.org/t/changing-gdm-gsettings-declaratively/49579/9)

**Edit**: Gnome extensions now also include their own [UUID](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix#L64), so you only have to add them up to your `systemPackages` to benefit from the dynamic mapping to enable them (or any other array containing the extension packages)
