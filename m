From: "on3iropolos" <on3iropolos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start X11 in Hyper-V VM because "no screen detected"
Date: Wed, 27 Sep 2023 15:06:15 +0000
Message-ID: <57290.c1737589458@nixpkgs.nixlore.dev>
In-Reply-To: <57290@nixpkgs.nixlore.dev>
References: <57290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57290#issuecomment-1737589458
X-GitHub-Login: on3iropolos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following works for me.

1. Install as usual with `gnome` and `gdm`.
2. Before restarting, add the following lines to your `configuration.nix` found at a path like `/tmp/.../etc/nixos/configuration.nix`
```
services.xserver = { modules = [ pkgs.xorg.xf86videofbdev ]; videoDrivers = [ "hyperv_fb" ]; };
users.users.gdm { extraGroups = [ "video" ]; };
users.users.XXYOURUSERNAMEXX { extraGroups = [ "video" ]; };
```
3. Reboot
4. If it still doesn't work, after a failed login (reaching blank underscore due to X failing) you can press `ALT-F2` to init a new session to login with `root`.
5. Don't forget to run `sudo nixos-rebuild switch` after changes.

_I also changed `services.printing.enable` to `false` although I don't think this was part of the solution._
