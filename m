From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxtyping: init at 1.8.3
Date: Fri, 15 Feb 2019 03:34:00 +0000
Message-ID: <55490.rc257095279@nixpkgs.nixlore.dev>
In-Reply-To: <55490.patch.773bd62dc916@nixpkgs.nixlore.dev>
References: <55490@nixpkgs.nixlore.dev> <55490.patch.773bd62dc916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55490#discussion_r257095279
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tuxtype/default.nix b/pkgs/games/tuxtype/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, fetchurl, pkgconfig, librsvg, SDL, SDL_image, SDL_mixer, SDL_ttf }:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.8.3";
> +  name = "tuxtype-${version}";
> +
> +  src = fetchurl {

You should use `fetchFromGitHub` with `rev = "upstream/${version}"`.
