From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Thu, 28 Nov 2019 19:02:58 +0000
Message-ID: <74242.rc351907277@nixpkgs.nixlore.dev>
In-Reply-To: <74242.patch.7712f8352a43@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.patch.7712f8352a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r351907277
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  nativeBuildInputs = [ meson ninja wrapGAppsHook cmake ];
> +
> +  meta = {
> +    homepage = "http://cinnamon.linuxmint.com";
> +    description = "The cinnamon-menu library";
> +
> +    platforms = stdenv.lib.platforms.linux;
> +    maintainers = [ stdenv.lib.maintainers.mkg20001 ];

A preferred style in nixpkgs is to do `meta with stdenv.lib; {` and don't use the `stdenv.lib` attr path here.
