From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viking: 1.7 -> 1.8
Date: Tue, 04 Feb 2020 20:08:03 +0000
Message-ID: <79188.rc374895414@nixpkgs.nixlore.dev>
In-Reply-To: <79188.rc374538077@nixpkgs.nixlore.dev>
References: <79188@nixpkgs.nixlore.dev> <79188.rc374538077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79188#discussion_r374895414
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/viking/default.nix b/pkgs/applications/misc/viking/default.nix
> @@ -1,24 +1,39 @@
> [...]
> -  configureFlags = [ "--disable-scrollkeeper --disable-mapnik" ];
> +  configureFlags = [
> +    "--disable-scrollkeeper"
> +  ] ++ stdenv.lib.optional (!withMapnik) "--disable-mapnik"
> +    ++ stdenv.lib.optional (!withGeoClue) "--disable-geoclue"
> +    ++ stdenv.lib.optional (!withMd5Hash) "--disable-nettle"
> +    ++ stdenv.lib.optional (!withOAuth) "--disable-oauth"
> +    ++ stdenv.lib.optional (!withMBTiles) "--disable-mbtiles";

Fixed.
