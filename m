From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Tue, 13 Mar 2018 10:08:01 +0000
Message-ID: <36902.rc174073874@nixpkgs.nixlore.dev>
In-Reply-To: <36902.patch.7842e5dda598@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev> <36902.patch.7842e5dda598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#discussion_r174073874
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
> @@ -1,23 +1,31 @@
> [...]
>  stdenv.mkDerivation rec {
>    name = "qgis-2.18.16";
>  
>    buildInputs = [ gdal qt4 flex openssl bison proj geos xlibsWrapper sqlite gsl qwt qscintilla
> -    fcgi libspatialindex libspatialite postgresql qjson qca2 txt2tags ] ++
> +    fcgi libspatialindex libspatialite postgresql qjson qca2 txt2tags pkgconfig
> +    (stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.IOKit)
> +    (stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.ApplicationServices)

Maybe append `lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [IOKit ApplicationServices])` instead of having these individual entries
