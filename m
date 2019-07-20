From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add spotifyd package and service
Date: Sat, 20 Jul 2019 14:52:51 +0000
Message-ID: <65092.rc305582887@nixpkgs.nixlore.dev>
In-Reply-To: <65092.rc305577206@nixpkgs.nixlore.dev>
References: <65092@nixpkgs.nixlore.dev> <65092.rc305577206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65092#discussion_r305582887
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotifyd/default.nix b/pkgs/applications/audio/spotifyd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [ pkgconfig openssl ]
> +    ++ stdenv.lib.optional withALSA alsaLib
> +    ++ stdenv.lib.optional withPulseAudio libpulseaudio
> +    ++ stdenv.lib.optional withPortAudio portaudio;
> +
> +  meta = with stdenv.lib; {
> +    description = "An open source Spotify client running as a UNIX daemon";
> +    homepage = https://github.com/Spotifyd/spotifyd;

(also see https://github.com/NixOS/rfcs/pull/45 )
