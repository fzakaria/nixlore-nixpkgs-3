From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxtyping: init at 1.8.3
Date: Fri, 15 Feb 2019 03:46:48 +0000
Message-ID: <55490.rc257096687@nixpkgs.nixlore.dev>
In-Reply-To: <55490.rc257095279@nixpkgs.nixlore.dev>
References: <55490@nixpkgs.nixlore.dev> <55490.rc257095279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55490#discussion_r257096687
X-GitHub-Login: aanderse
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

Weird... the source code is different when i do this.

  src = fetchFromGitHub {
    owner = "tux4kids";
    repo = "tuxtype";
    rev = "upstream/${version}";
    sha256 = "1i33rhi9gpzfml4hd73s18h6p2s8zcr26va2vwf2pqqd9fhdwpsg";
  };

substitute(): ERROR: file 'Makefile.in' does not exist
builder for '/nix/store/y26mjr7nfg5if9k06k77zai964gd8xmr-tuxtype-1.8.3.drv' failed with exit code 1

Makefile.in existed when I used fetchurl but not when I use fetchFromGitHub. Even when I remove reference to Makefile.in it won't compile, with other errors.

Why would the source code be different?
