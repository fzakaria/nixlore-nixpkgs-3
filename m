From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: add option to override footprint, symbol and 3d model locations
Date: Mon, 12 Oct 2020 20:53:19 +0000
Message-ID: <85456.rc503526657@nixpkgs.nixlore.dev>
In-Reply-To: <85456.rc503524967@nixpkgs.nixlore.dev>
References: <85456@nixpkgs.nixlore.dev> <85456.rc503524967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85456#discussion_r503526657
X-GitHub-Login: matthuszagh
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

Actually my commit shouldn't work because `symbols` etc aren't defined here. I need `passthru.libraries.symbols`. But won't this prevent doing this in the upper let? That's why I placed this here.
