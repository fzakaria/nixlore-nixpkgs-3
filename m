From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A GNOME Shell extension breaks GNOME Shell
Date: Thu, 04 Jan 2018 16:05:06 +0000
Message-ID: <30022.c355321913@nixpkgs.nixlore.dev>
In-Reply-To: <30022@nixpkgs.nixlore.dev>
References: <30022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30022#issuecomment-355321913
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I managed to make this extension works following https://github.com/NixOS/nixpkgs/issues/30022#issuecomment-334570296 by adding this to my configuration.nix file:
```nix
services.xserver.desktopManager.gnome3.sessionPath = [
pkgs.json_glib
pkgs.glib_networking
pkgs.libgtop ];
```
Not sure if all of this is necessary.

Note that a simple ``nixos-rebuild switch`` is not enough,  you MUST restart the display manager (or reboot) to make this works
