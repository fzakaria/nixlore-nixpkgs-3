From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.scikitlearn: 0.20.3 -> 0.21.2
Date: Sat, 22 Jun 2019 12:15:51 +0000
Message-ID: <63591.rc296444110@nixpkgs.nixlore.dev>
In-Reply-To: <63591.patch.7035680ec808@nixpkgs.nixlore.dev>
References: <63591@nixpkgs.nixlore.dev> <63591.patch.7035680ec808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63591#discussion_r296444110
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikitlearn/default.nix b/pkgs/development/python-modules/scikitlearn/default.nix
> @@ -1,21 +1,29 @@
> [...]
>  
>    buildInputs = [ pillow gfortran glibcLocales ];
> -  propagatedBuildInputs = [ numpy scipy numpy.blas ];
> +  propagatedBuildInputs = [
> +    numpy
> +    scipy
> +    numpy.blas
> +    cython

I _think_ `cython` can be a `buildInput` instead?
