From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clementine: provide free derivation by default
Date: Sat, 07 Apr 2018 05:49:49 +0000
Message-ID: <38513.rc179909343@nixpkgs.nixlore.dev>
In-Reply-To: <38513.patch.ef5e212d2095@nixpkgs.nixlore.dev>
References: <38513@nixpkgs.nixlore.dev> <38513.patch.ef5e212d2095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38513#discussion_r179909343
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
> @@ -104,46 +106,26 @@ let
> [...]
>      enableParallelBuilding = true;
>      meta = with stdenv.lib; {
>        homepage = http://www.clementine-player.org;
>        description = "Spotify integration for Clementine";
>        # The blob itself is Apache-licensed, although libspotify is unfree.
> -      license = licenses.asl20;
> +      # Therefore the license will be marked as `unfree` because of its dependencies.
> +      license = licenses.unfree;

Not sure whether that is needed. Because of its dependency on `libspotify` the leaf will be unfree and thus this package would fail to build or install because it requires unfree software.
