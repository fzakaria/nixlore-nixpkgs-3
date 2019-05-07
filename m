From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.loo-py: init at 2017.2
Date: Tue, 07 May 2019 13:10:46 +0000
Message-ID: <59657.rc281620794@nixpkgs.nixlore.dev>
In-Reply-To: <59657.rc281404465@nixpkgs.nixlore.dev>
References: <59657@nixpkgs.nixlore.dev> <59657.rc281404465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59657#discussion_r281620794
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/symengine/default.nix b/pkgs/development/python-modules/symengine/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  postConfigure = ''
> +    substituteInPlace setup.py \
> +      --replace "\"cmake\"" "\"${cmake}/bin/cmake\""
> +
> +    substituteInPlace cmake/FindCython.cmake \
> +      --replace "SET(CYTHON_BIN cython" "SET(CYTHON_BIN ${cython}/bin/cython"

Great didn't know that you could do this!
