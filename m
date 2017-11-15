From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 with Wayland backend ignores options in settings.ini
Date: Wed, 15 Nov 2017 09:22:02 +0000
Message-ID: <31293.c344533496@nixpkgs.nixlore.dev>
In-Reply-To: <31293@nixpkgs.nixlore.dev>
References: <31293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31293#issuecomment-344533496
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upstream issue. Wayland backend overrides GtkSettings by GSettings, so configuring via settings.ini doesn't work. Unless upstream fixes this, if you want to configure Gtk settings under Wayland and outside of Gnome, you must use add
```nix
services.dbus.packages = with pkgs; [ gnome3.dconf ];
environment.systemPackages = with pkgs; [ gnome3.dconf-editor ];
```
to your configuration.nix and use `dconf-editor` for configuration.

Packages of interest must use `wrapGAppsHook` or alternatively check that `programs.dconf.enable = true;`
