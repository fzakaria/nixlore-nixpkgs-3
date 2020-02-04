From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viking: 1.7 -> 1.8
Date: Tue, 04 Feb 2020 08:46:26 +0000
Message-ID: <79188.rc374538077@nixpkgs.nixlore.dev>
In-Reply-To: <79188.patch.a1caeda72cf4@nixpkgs.nixlore.dev>
References: <79188@nixpkgs.nixlore.dev> <79188.patch.a1caeda72cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79188#discussion_r374538077
X-GitHub-Login: marsam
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

```
  configureFlags = [
    "--disable-scrollkeeper"
    (stdenv.lib.enableFeature withMapnik "mapnik")
    (stdenv.lib.enableFeature withGeoClue "geoclue")
    (stdenv.lib.enableFeature withMd5Hash "nettle")
    (stdenv.lib.enableFeature withOAuth "oauth")
    (stdenv.lib.enableFeature withMBTiles "mbtiles")
  ];
```
