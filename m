From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Darwin closed-source apps: init Steam, Spotify
Date: Thu, 24 Nov 2016 08:30:55 +0000
Message-ID: <20670.rc89452096@nixpkgs.nixlore.dev>
In-Reply-To: <20670.rc89447395@nixpkgs.nixlore.dev>
References: <20670@nixpkgs.nixlore.dev> <20670.rc89447395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20670#discussion_r89452096
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/darwin.nix b/pkgs/applications/audio/spotify/darwin.nix
> @@ -0,0 +1,28 @@
> +{ fetchurl, stdenv, lib, undmg }:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.0.42.151.g19de0aa6";
> +  name = "spotify-mac";
> +
> +  src = fetchurl {
> +    url = "http://download.spotify.com/Spotify.dmg";

Yeah, that's going to be hard for applications like that in general.
