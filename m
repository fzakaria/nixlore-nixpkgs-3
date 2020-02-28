From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.fastapi: 0.45.0 -> 0.49.0
Date: Fri, 28 Feb 2020 17:47:11 +0000
Message-ID: <81305.rc385834149@nixpkgs.nixlore.dev>
In-Reply-To: <81305.patch.cc2c47ee915b@nixpkgs.nixlore.dev>
References: <81305@nixpkgs.nixlore.dev> <81305.patch.cc2c47ee915b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81305#discussion_r385834149
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
> @@ -37,16 +48,9 @@ buildPythonPackage rec {
> [...]
>    ];
> 
> -  # starlette pinning kept in place due to 0.12.9 being a hard
> -  # dependency luckily fastapi is currently the only dependent on
> -  # starlette. Please remove pinning when possible
> -  postPatch = ''
> -    substituteInPlace pyproject.toml \
> -      --replace "pydantic >=0.32.2,<=0.32.2" "pydantic"

please do this version patching for starlette
