From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Darwin closed-source apps: init Steam, Spotify
Date: Sun, 27 Nov 2016 09:06:17 +0000
Message-ID: <20670.rc89685878@nixpkgs.nixlore.dev>
In-Reply-To: <20670.rc89447395@nixpkgs.nixlore.dev>
References: <20670@nixpkgs.nixlore.dev> <20670.rc89447395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20670#discussion_r89685878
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

This is what they link to on the website (but with a versioned file)
https://d1clcicqv97n4s.cloudfront.net/Spotify-1.0.42.151.g19de0aa6.dmg
