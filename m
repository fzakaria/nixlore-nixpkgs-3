From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clementine: provide free derivation by default
Date: Sat, 07 Apr 2018 09:34:45 +0000
Message-ID: <38513.rc179912876@nixpkgs.nixlore.dev>
In-Reply-To: <38513.rc179909343@nixpkgs.nixlore.dev>
References: <38513@nixpkgs.nixlore.dev> <38513.rc179909343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38513#discussion_r179912876
X-GitHub-Login: Ma27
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

I'll change that for now. The original issue was filed because of the package shipped with a free license, but `libspotify` broke the evaluation on systems which disallow unfree packages. However the affected package is now named `clementineUnfree`, so I guess that it should be sufficiently obvious :)
