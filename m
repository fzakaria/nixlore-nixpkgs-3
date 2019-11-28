From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Thu, 28 Nov 2019 19:08:21 +0000
Message-ID: <74242.rc351908142@nixpkgs.nixlore.dev>
In-Reply-To: <74242.patch.7712f8352a43@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.patch.7712f8352a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r351908142
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  buildInputs = [ glib gobjectIntrospection pkgconfig ];
> +  nativeBuildInputs = [ meson ninja wrapGAppsHook cmake ];
> +
> +  meta = {
> +    homepage = "http://cinnamon.linuxmint.com";
> +    description = "The cinnamon-menu library";

This description isn't great
```suggestion
    description = "A menu system for the Cinnamon project";
```

it's also nixpkgs convention to not include the software's name in the description.
