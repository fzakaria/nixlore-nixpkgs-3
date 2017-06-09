From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lbreakout2: init at 2.6.5
Date: Fri, 09 Jun 2017 10:02:10 +0000
Message-ID: <26483.rc121092138@nixpkgs.nixlore.dev>
In-Reply-To: <26483.patch.7d87d234d390@nixpkgs.nixlore.dev>
References: <26483@nixpkgs.nixlore.dev> <26483.patch.7d87d234d390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26483#discussion_r121092138
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/lbreakout2/default.nix b/pkgs/games/lbreakout2/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchurl, SDL, SDL_mixer, zlib, libpng, gcc }:
> +
> +stdenv.mkDerivation rec {
> +  name = "lbreakout2-${version}";
> +  version = "2.6.5";
> +  buildInputs = [ SDL SDL_mixer zlib libpng gcc ];

gcc is already added to the build environment via stdenv (unless cc is overridden). Is there a particular reason for adding it explicitly?
