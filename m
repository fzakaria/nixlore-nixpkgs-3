From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 5.12 -> 6.0
Date: Tue, 26 May 2020 22:45:03 +0000
Message-ID: <87274.rc430747852@nixpkgs.nixlore.dev>
In-Reply-To: <87274.patch.84ca1c925397@nixpkgs.nixlore.dev>
References: <87274@nixpkgs.nixlore.dev> <87274.patch.84ca1c925397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87274#discussion_r430747852
X-GitHub-Login: jtojnar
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

We prefer having patches just after `src`, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
