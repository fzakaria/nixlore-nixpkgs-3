From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sanic: 19.3.1 -> 19.6.3 (and fix websockets and other issues)
Date: Mon, 23 Sep 2019 19:21:36 +0000
Message-ID: <68321.rc327286830@nixpkgs.nixlore.dev>
In-Reply-To: <68321.rc326861678@nixpkgs.nixlore.dev>
References: <68321@nixpkgs.nixlore.dev> <68321.rc326861678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68321#discussion_r327286830
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
> @@ -35,6 +35,11 @@ buildPythonPackage rec {
>  
>    patches = [ ./setup.patch ];
>  
> +  # LICENCE.md gets propagated without this, causing collisions
> +  postInstall = ''
> +    rm $out/LICENSE.md
> +  '';

It seems to be [listed](https://github.com/encode/uvicorn/blob/141a817d66bfa3c5a3d0810fd2fa6a239f5f187e/setup.py#L64) in Uvicorn's `setup.py` as a `data_file` so [this happens](https://docs.python.org/2/distutils/setupscript.html#installing-additional-files). Somebody has already filed an [issue](https://github.com/encode/uvicorn/issues/392).
