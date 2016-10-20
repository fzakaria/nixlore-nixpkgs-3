From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to 16.09, cannot log in with GNOME 3.
Date: Thu, 20 Oct 2016 18:43:28 +0000
Message-ID: <19269.c255192702@nixpkgs.nixlore.dev>
In-Reply-To: <19269@nixpkgs.nixlore.dev>
References: <19269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19269#issuecomment-255192702
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I mentioned in the other issue, there are probably incompatibilities if you use only one part of gnome.

I don't know what should happen if you set desktopManager to gnome3 and windowManager to xmonad. 
To be honest I don't even know what setting a desktopManager should do in general.

But judging from the error I extracted last time from your log and a quick glance at the code there seems to be a problem somewhere around https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L112-L135

Setting `services.xserver.desktopManager.gnome3.enable = true;` should create a session with `manage = desktop` and setting `services.xserver.windowManager.xmonad.enable = true;` should create a session with `manage = window`.

You should try to debug why that script thinks you want to use windowManager=gnome3. Maybe `cfg.windowManager.default` is somehow overwritten by the gnome desktopManager module or anything like that.

Can you check `nixos-option services.xserver.windowManager`, in particular `nixos-option services.xserver.windowManager.default`
