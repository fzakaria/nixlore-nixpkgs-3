From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Fri, 11 Oct 2019 17:04:22 +0000
Message-ID: <69559.c541145580@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-541145580
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. The problem is that if a certain user doesn't have modules enabled which somehow add `pkgs.gtk3` to `systemPackages`, he encounters this issue. I don't enable any GUI related module in `configuration.nix` besides `xserver` and I'm experiencing this issue. In comparison, enabling gnome desktop-manager will do this:

https://github.com/NixOS/nixpkgs/blob/1739d34904601ce9be8a0dea50ffd3644b81f54b/nixos/modules/services/x11/desktop-managers/gnome3.nix#L265-L279

Mate as well:

https://github.com/NixOS/nixpkgs/blob/1739d34904601ce9be8a0dea50ffd3644b81f54b/nixos/modules/services/x11/desktop-managers/mate.nix#L77-L85

Pantheon:

https://github.com/NixOS/nixpkgs/blob/1739d34904601ce9be8a0dea50ffd3644b81f54b/nixos/modules/services/x11/desktop-managers/pantheon.nix#L174-L190

Xfce:

https://github.com/NixOS/nixpkgs/blob/1739d34904601ce9be8a0dea50ffd3644b81f54b/nixos/modules/services/x11/desktop-managers/xfce4-14.nix#L51-L54

This is quite a dilemma... Even if the services `printing` and `xserver` are enabled, it'll be pretty heuristic to be sure the user will want this package permanently in the store.

Perhaps a new configuration to be named `services.printing.enablePrintingFromGui` would be appropriate?
