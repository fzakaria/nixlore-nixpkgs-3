From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdm: refactor to properly handle wayland sessions
Date: Wed, 08 Jan 2020 01:31:10 +0000
Message-ID: <76985.c571851276@nixpkgs.nixlore.dev>
In-Reply-To: <76985@nixpkgs.nixlore.dev>
References: <76985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76985#issuecomment-571851276
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With `services.xserver.desktopManager.gnome3.enable = true` and `gdm` we'll get a build error around here:
> 
> https://github.com/NixOS/nixpkgs/blob/09e3b355a9fe4a3cf9d170651edb8bec2ac96e6f/nixos/modules/system/boot/systemd-lib.nix#L150
> 
> The solution with the least resistance is probably adding an option to the gnome desktop that adds `gnome-session` as a systemd package, adds `gnome-shell` as a portal and turns portals on (which also adds the systemd stuff) and installs `adwaita-icon-theme`. Not very pretty though, but works around the limitation of not being able to add duplicate systemd packages.

I'd much rather fix the bug of duplicates not working in `systemd.packages`.
I've ran into it before.
