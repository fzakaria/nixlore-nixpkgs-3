From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python user documentation: fix code highlighting, use valid Nix expressions
Date: Sun, 05 Mar 2017 17:16:19 +0000
Message-ID: <23535.rc104318087@nixpkgs.nixlore.dev>
In-Reply-To: <23535.patch.7132f8474b10@nixpkgs.nixlore.dev>
References: <23535@nixpkgs.nixlore.dev> <23535.patch.7132f8474b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23535#discussion_r104318087
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -277,33 +289,38 @@ find each of them in a different folder, and therefore we have to set `LDFLAGS`
> [...]
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/p/pyFFTW/pyFFTW-${version}.tar.gz";
> +      sha256 = "f6bbb6afa93085409ab24885a1a3cdb8909f095a142f4d49e346f2bd1b789074";
> +    };
>  
> -  buildInputs = [ pkgs.fftw pkgs.fftwFloat pkgs.fftwLongDouble];
> +    buildInputs = [ pkgs.fftw pkgs.fftwFloat pkgs.fftwLongDouble];

Can we consider using `with pkgs` here?
