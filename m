From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TZDIR not set in gnome3 session
Date: Fri, 10 Jul 2020 18:22:23 +0000
Message-ID: <86730.c656817548@nixpkgs.nixlore.dev>
In-Reply-To: <86730@nixpkgs.nixlore.dev>
References: <86730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86730#issuecomment-656817548
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make sure the problem comes from the `gnome-session-wayland.service` override I'd comment the whole thing out and see if the problem persists (it's only used to launch with extra capabilites).

> do you remember what that was about?

When building systemd services NixOS defaults to a [very minimal PATH](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix#L256-L265) which isn't meant for user services. So IIRC instead of inheriting the path from the systemd user environment (which user services usually do) the service would reset the PATH to something broken.

I might be mistaken, but I'm fairly certain not having `environment = mkForce {};` will leave you with a broken system.

> Though TZDIR seems to be in the environment in either case:

Yeah, looks like that's added globally to all systemd services NixOS makes; https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix#L333. I don't see how that could cause any trouble tbh. 

Now wayland and X11 handles environment setup somewhat differently. On wayland it's done through a login shell (https://gitlab.gnome.org/GNOME/gnome-session/-/blob/master/gnome-session/gnome-session.in) while on X11 it's done through a shared wrapper: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L31-L107.

I'm fairly certain I've seen some differences in the local/time handling between Wayland and X11 long before we implemented the real time wrapper, so my guess is the problem comes from the difference in how Wayland and X11 sets up the environment.
