From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qgnomeplatform requires gsettings-desktop-schemas
Date: Mon, 23 Mar 2020 21:24:39 +0000
Message-ID: <81866.c602864240@nixpkgs.nixlore.dev>
In-Reply-To: <81866@nixpkgs.nixlore.dev>
References: <81866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81866#issuecomment-602864240
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @lovesegfault You use sway right? Even there these should be available...
> 
> That is correct; I use sway configured with home-manager. Relevant configs:
> https://github.com/lovesegfault/nix-config/blob/cd133cb86e1fbc20083f2f7bbdb442c1834ae8f3/sway/default.nix#L12-L24
> https://github.com/lovesegfault/nix-config/blob/cd133cb86e1fbc20083f2f7bbdb442c1834ae8f3/sway/sway.nix
> https://github.com/lovesegfault/nix-config/blob/cd133cb86e1fbc20083f2f7bbdb442c1834ae8f3/users/bemeurer/sway/sway.nix

This `withGtkWrapper` https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/sway/wrapper.nix#L36, should probably pull in `gtk3`, `glib`, and `gsettings-desktop-schemas` also.
