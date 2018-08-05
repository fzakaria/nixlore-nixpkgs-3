From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ams-lv2: use python3
Date: Sun, 05 Aug 2018 21:43:22 +0000
Message-ID: <44412.rc207749320@nixpkgs.nixlore.dev>
In-Reply-To: <44412.rc207749056@nixpkgs.nixlore.dev>
References: <44412@nixpkgs.nixlore.dev> <44412.rc207749056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44412#discussion_r207749320
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ams-lv2/default.nix b/pkgs/applications/audio/ams-lv2/default.nix
> @@ -12,13 +12,13 @@ stdenv.mkDerivation  rec {
>    };
>  
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ cairo fftw gtkmm2 lv2 lvtk python ];
> +  buildInputs = [ cairo fftw gtkmm2 lv2 lvtk ];
>  
> -  configurePhase = "python waf configure --prefix=$out";
> +  configurePhase = "${python3.interpreter} waf configure --prefix=$out";

Also, for example, someone might want to replace `python3` by a different implementation like `pypy`, which does not provide the `python` executable afaik.
