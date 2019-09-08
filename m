From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: add wrapGAppsHook for icons (fixed for strictDeps)
Date: Sun, 08 Sep 2019 18:42:43 +0000
Message-ID: <68287.rc322023393@nixpkgs.nixlore.dev>
In-Reply-To: <68287.patch.cd04b610ba34@nixpkgs.nixlore.dev>
References: <68287@nixpkgs.nixlore.dev> <68287.patch.cd04b610ba34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68287#discussion_r322023393
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -40,13 +41,14 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ pkgconfig cmake makeWrapper python2Env wrapGAppsHook ]
>      ++ (with perlPackages; [ perl XMLParser ]);
>    buildInputs = [
>      libXft libpng zlib popt boehmgc
>      libxml2 libxslt glib gtkmm2 glibmm libsigcxx lcms boost gettext
>      gsl poppler imagemagick libwpg librevenge
>      libvisio libcdr libexif potrace hicolor-icon-theme
> +    gdk-pixbuf librsvg

Could you remove `gdk-pixbuf` and add explanation comment for parity with Inkscape 1.0?

https://github.com/NixOS/nixpkgs/pull/50286/files#diff-4b701efaede08d4c9cb9f9a3be9154e4R124
