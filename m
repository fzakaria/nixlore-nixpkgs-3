From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnss-sdr: init at 0.0.9 (and patch armadillo's buildInputs)
Date: Sat, 22 Jul 2017 07:32:02 +0000
Message-ID: <27505.rc128891825@nixpkgs.nixlore.dev>
In-Reply-To: <27505.rc128891644@nixpkgs.nixlore.dev>
References: <27505@nixpkgs.nixlore.dev> <27505.rc128891644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27505#discussion_r128891825
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnss-sdr/default.nix b/pkgs/applications/misc/gnss-sdr/default.nix
> @@ -0,0 +1,61 @@
> +{ stdenv, fetchFromGitHub
> +, armadillo
> +, blas

A fair concern, but without them the build fails with one of these two messages:

>      The LAPACK library has not been found.
>      You can try to install it by typing:
>      sudo apt-get install liblapack-dev
>     CMake Error at CMakeLists.txt:762 (message):
>       LAPACK is required to build gnss-sdr

or

>      The BLAS library has not been found.
>      You can try to install it by typing:
>      sudo apt-get install libopenblas-dev
>     CMake Error at CMakeLists.txt:783 (message):
>       BLAS is required to build gnss-sdr

Also, I tested building with both `openblasCompat` and `openblas`, and the configure script failed to detect either one. It only accepts `blas`. Which is funny since the Debian package it helpfully suggests installing is for openblas...

I don't understand any of the relevant code well enough to guess what the right fix is. In particular, I haven't worked with lapack/blas before, but I'm also not super comfortable with cmake. Any suggestions?
