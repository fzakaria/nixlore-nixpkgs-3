From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 5.12 -> 6.0
Date: Wed, 27 May 2020 09:43:57 +0000
Message-ID: <87274.rc430991676@nixpkgs.nixlore.dev>
In-Reply-To: <87274.rc430747852@nixpkgs.nixlore.dev>
References: <87274@nixpkgs.nixlore.dev> <87274.rc430747852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87274#discussion_r430991676
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -111,35 +107,43 @@ in stdenv.mkDerivation rec {
> [...]
>      "--freedesktop"
> -    "--with-backends=jack,alsa,dummy"
> +    "--with-backends=jack,alsa,dummy,pulseaudio"
> +    "--qm-dsp-include=${qm-dsp}/include/qm-dsp"
>    ];
>  
> -  NIX_CFLAGS_COMPILE = "-I${qm-dsp}/include/qm-dsp";
> +  patches = [

Addressed in 84ca1c92539738c904b1ca35f264f2f02a370b56
