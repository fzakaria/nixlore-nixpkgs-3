From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add spotifyd package and service
Date: Sat, 20 Jul 2019 11:42:06 +0000
Message-ID: <65092.rc305577171@nixpkgs.nixlore.dev>
In-Reply-To: <65092.patch.e6dd87c438ed@nixpkgs.nixlore.dev>
References: <65092@nixpkgs.nixlore.dev> <65092.patch.e6dd87c438ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65092#discussion_r305577171
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotifyd/default.nix b/pkgs/applications/audio/spotifyd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  cargoBuildFlags = [
> +    "--no-default-features"
> +    "--features"
> +    "${stdenv.lib.optionalString withALSA "alsa_backend,"}${stdenv.lib.optionalString withPulseAudio "pulseaudio_backend,"}${stdenv.lib.optionalString withPortAudio "portaudio_backend,"}"
> +  ];
> +
> +  buildInputs = [ pkgconfig openssl ]

I believe `pkgconfig` belongs under `nativeBuildInputs` instead.
