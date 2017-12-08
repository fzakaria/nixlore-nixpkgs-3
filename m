From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puredata: 0.47-1 -> 0.48-0
Date: Fri, 08 Dec 2017 20:14:33 +0000
Message-ID: <32467.rc155866074@nixpkgs.nixlore.dev>
In-Reply-To: <32467.patch.3aab3198f8df@nixpkgs.nixlore.dev>
References: <32467@nixpkgs.nixlore.dev> <32467.patch.3aab3198f8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32467#discussion_r155866074
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/puredata/default.nix b/pkgs/applications/audio/puredata/default.nix
> @@ -1,30 +1,31 @@
> [...]
> -  patchPhase = ''
> -    rm portaudio/configure.in
> -  '';
> -
>    nativeBuildInputs = [ autoreconfHook gettext makeWrapper ];
>  
> -  buildInputs = [ alsaLib libjack2 ];
> +  buildInputs = [ alsaLib libjack2 fftwSinglePrec];

Why not `fftw`? If `fftwSinglePrec` is preferred, this should be specified in `all-packages.nix` with `fftw = fftwSinglePrec`.
