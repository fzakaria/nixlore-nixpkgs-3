From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: match XCURSOR_PATH spec
Date: Thu, 14 Nov 2019 01:15:27 +0000
Message-ID: <69031.c553678574@nixpkgs.nixlore.dev>
In-Reply-To: <69031@nixpkgs.nixlore.dev>
References: <69031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69031#issuecomment-553678574
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you find yourself with an error like this:

```
error: The unique option `environment.variables.XCURSOR_PATH' is defined multiple times, in:
 - /home/grahamc/projects/grahamc/nixos-config/devices/petunia/configuration.nix
 - /home/grahamc/projects/github.com/NixOS/nixpkgs/nixos/modules/config/shells-environment.nix.
(use '--show-trace' to show detailed location information)
```

then you probably have a line in your config like:

```
environment.variables.XCURSOR_PATH = [ "${pkgs.gnome3.adwaita-icon-theme}/share/icons" ];
```

and you can just put `pkgs.gnome3.adwaita-icon-theme` in your systemPackages instead, _or_ use `lib.mkForce`.
