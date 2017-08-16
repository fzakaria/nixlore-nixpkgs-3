From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Wed, 16 Aug 2017 22:29:18 +0000
Message-ID: <28053.rc133583640@nixpkgs.nixlore.dev>
In-Reply-To: <28053.patch.b73e3b6095e5@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev> <28053.patch.b73e3b6095e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#discussion_r133583640
X-GitHub-Login: jtojnar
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

This should not be necessary if we add python as a dependency according to [docs](https://github.com/NixOS/nixpkgs/blob/cb2f2aa563a5be0eca70d3a16a9351a7d419438f/doc/languages-frameworks/python.md#interpreters). It should probably be listed anyway, otherwise the pygobject dependency could not be used.
