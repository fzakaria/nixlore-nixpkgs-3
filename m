From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: enable dbus features, fix playback issues
Date: Fri, 17 Jan 2020 06:57:08 +0000
Message-ID: <77853.rc367792235@nixpkgs.nixlore.dev>
In-Reply-To: <77853.patch.ebf359129097@nixpkgs.nixlore.dev>
References: <77853@nixpkgs.nixlore.dev> <77853.patch.ebf359129097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77853#discussion_r367792235
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotifyd/default.nix b/pkgs/applications/audio/spotifyd/default.nix
> @@ -19,13 +27,12 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    "${stdenv.lib.optionalString withALSA "alsa_backend,"}${stdenv.lib.optionalString withPulseAudio "pulseaudio_backend,"}${stdenv.lib.optionalString withPortAudio "portaudio_backend,"}"
> +    "--features" (stdenv.lib.concatStringsSep "," features)
>    ];
>  
>    nativeBuildInputs = [ pkgconfig ];
>  
> -  buildInputs = [ openssl ]
> +  buildInputs = [ openssl dbus_libs ]

Just use `dbus`. `dbus_libs` is a deprecated alias.
