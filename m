From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Mon, 22 Jun 2020 09:34:09 +0000
Message-ID: <88767.c647402346@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#issuecomment-647402346
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just launched phosh from the command-line; is there a better/intended way to use this module that would have hardware.opengl.enabled already enabled (eg. using a display manager or GNOME in some way)?

It would probably need https://github.com/NixOS/nixpkgs/pull/88767#discussion_r443320432, and to add it `services.xserver.displayManager.sessionPackages`. I'm also feeling, it's possible the environment is inadaquate to run applications and be usable, and that's just because it doesn't have similar configs that a full out desktop manager module would have. It seems to be inspired the sway module https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/sway.nix, to be used like just a window manager, but that doesn't seem correct to me at all.

I believe enabling xserver enables a few things, the following is in the sway module, so I assume it is probably this:
```nix
hardware.opengl.enable = mkDefault true;
fonts.enableDefaultFonts = mkDefault true;
```

And enabling  https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/gnome3.nix#L205 `services.gnome3.core-os-services`, will give all the base services used in gnome.
I'm not sure how much the environment with phosh is going to differ, I would assume what is distributed there is trying to mimic the gnome environment as much as possible.
