From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Mon, 21 Aug 2017 22:26:35 +0000
Message-ID: <28053.rc134346079@nixpkgs.nixlore.dev>
In-Reply-To: <28053.rc133583640@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev> <28053.rc133583640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#discussion_r134346079
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/3.24/misc/gnome-tweak-tool/default.nix b/pkgs/desktops/gnome-3/3.24/misc/gnome-tweak-tool/default.nix
> @@ -15,14 +13,17 @@ in stdenv.mkDerivation rec {
> [...]
> -                  python2Packages.pygobject3.dev pythonEnv gobjectIntrospection ];
> +                  gnome3.gnome_desktop wrapGAppsHook gobjectIntrospection
> +                ];
>  
> -  PYTHONPATH = "$out/${pythonEnv.python.sitePackages}";
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix PYTHONPATH : "$out/${python2Packages.python.sitePackages}")

Thanks. I made the change but I'm a few hours of compilation away from confirming whether it works. Will update PR with comments when tested.
