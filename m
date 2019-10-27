From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keeperrl: init at 2019-10-21
Date: Sun, 27 Oct 2019 23:21:13 +0000
Message-ID: <72051.rc339370489@nixpkgs.nixlore.dev>
In-Reply-To: <72051.patch.df339586450c@nixpkgs.nixlore.dev>
References: <72051@nixpkgs.nixlore.dev> <72051.patch.df339586450c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72051#discussion_r339370489
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  patches = [ ./makefile_cflags.patch ];
> +
> +  buildInputs = [
> +    SDL2 SDL2_image openal libvorbis zlib curl libGL makeWrapper
> +  ] ++ stdenv.lib.optional stdenv.isDarwin boost ;
> +
> +  # Needed so the builder finds SDL.h
> +  CFLAGS = "-I${SDL2.dev}/include/SDL2";

I think `NIX_CFLAGS_COMPILE = [ "-I ..." ]` should be used instead, which will end up in CFLAGS but with some extra stuff.
