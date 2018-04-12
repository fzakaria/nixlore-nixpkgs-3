From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvxopt: 1.1.7 -> 1.1.9, add optional extensions
Date: Thu, 12 Apr 2018 06:00:41 +0000
Message-ID: <38780.rc180972110@nixpkgs.nixlore.dev>
In-Reply-To: <38780.patch.156e910b6d2d@nixpkgs.nixlore.dev>
References: <38780@nixpkgs.nixlore.dev> <38780.patch.156e910b6d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38780#discussion_r180972110
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cvxopt/default.nix b/pkgs/development/python-modules/cvxopt/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    export CVXOPT_GLPK_INC_DIR=${glpk}/include
> +  '' + stdenv.lib.optionalString withFftw ''
> +    export CVXOPT_BUILD_FFTW=1
> +    export CVXOPT_FFTW_LIB_DIR=${fftw}/lib
> +    export CVXOPT_FFTW_INC_DIR=${fftw.dev}/include
> +  '';
> +  checkPhase = ''
> +    python -m unittest discover -s tests

Replace `python` by `${python.interpreter}`
