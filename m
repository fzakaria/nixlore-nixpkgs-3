From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce4-13: init
Date: Fri, 29 Dec 2017 00:11:04 +0000
Message-ID: <32763.rc159013443@nixpkgs.nixlore.dev>
In-Reply-To: <32763.patch.21159d8f1738@nixpkgs.nixlore.dev>
References: <32763@nixpkgs.nixlore.dev> <32763.patch.21159d8f1738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32763#discussion_r159013443
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce4-13/xfce4-terminal/default.nix b/pkgs/desktops/xfce4-13/xfce4-terminal/default.nix
> @@ -0,0 +1,15 @@
> [...]
> +mkXfceDerivation rec {
> +  category = "apps";
> +  pname = "xfce4-terminal";
> +  version = "0.8.6";
> +
> +  sha256 = "1a0b2ih552zhbbx1fc5ad80nafvkc5my3gw89as4mvycnhyd5inj";
> +
> +  buildInputs = [ gtk3 libxfce4ui vte ];

I noticed in #33154 that `wrapGAppsHook` is required.
