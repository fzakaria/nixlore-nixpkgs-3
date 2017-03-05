From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python user documentation: fix code highlighting, use valid Nix expressions
Date: Sun, 05 Mar 2017 18:01:43 +0000
Message-ID: <23535.rc104319168@nixpkgs.nixlore.dev>
In-Reply-To: <23535.patch.7132f8474b10@nixpkgs.nixlore.dev>
References: <23535@nixpkgs.nixlore.dev> <23535.patch.7132f8474b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23535#discussion_r104319168
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -277,33 +289,38 @@ find each of them in a different folder, and therefore we have to set `LDFLAGS`
> [...]
>  
> -  LDFLAGS="-L${pkgs.fftw.dev}/lib -L${pkgs.fftwFloat.out}/lib -L${pkgs.fftwLongDouble.out}/lib"
> -  CFLAGS="-I${pkgs.fftw.dev}/include -I${pkgs.fftwFloat.dev}/include -I${pkgs.fftwLongDouble.dev}/include"
> -  '';
> +    # FIXME!
> +    LDFLAGS="-L${pkgs.fftw.dev}/lib -L${pkgs.fftwFloat.out}/lib -L${pkgs.fftwLongDouble.out}/lib"
> +    CFLAGS="-I${pkgs.fftw.dev}/include -I${pkgs.fftwFloat.dev}/include -I${pkgs.fftwLongDouble.dev}/include"
> +    '';

@matthiasbeyer, @FRidh, what is actually supposed to be [here](https://github.com/NixOS/nixpkgs/blame/4c1525c1f8985ffeb3b0310edeaa2e61b4977f9c/doc/languages-frameworks/python.md#L296-L298)?
