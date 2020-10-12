From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: add option to override footprint, symbol and 3d model locations
Date: Mon, 12 Oct 2020 21:07:33 +0000
Message-ID: <85456.rc503532685@nixpkgs.nixlore.dev>
In-Reply-To: <85456.rc503524967@nixpkgs.nixlore.dev>
References: <85456@nixpkgs.nixlore.dev> <85456.rc503524967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85456#discussion_r503532685
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -187,27 +190,34 @@ stdenv.mkDerivation rec {
> [...]
> -    "--prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
> -    # wrapGAppsHook did these two as well, no idea if it matters...
> -    "--prefix XDG_DATA_DIRS : ${cups}/share"
> -    "--prefix GIO_EXTRA_MODULES : ${gnome3.dconf}/lib/gio/modules"
> +  makeWrapperArgs =
> +    let
> +      # Use user-provided symbol, footprint and 3D package locations if set.
> +      symbols = if symbolsPath != null then symbolsPath else symbols;

That's why `with` is an anti pattern. Get rid of it, and put in `passthru.libraries.symbols` the real value according to the override.
