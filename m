From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Fri, 12 Jun 2020 13:19:48 +0000
Message-ID: <67338.rc439413434@nixpkgs.nixlore.dev>
In-Reply-To: <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r439413434
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
> @@ -26,21 +40,29 @@ buildPythonPackage rec {
> [...]
> +
> +  makeFlags = lib.optionals mpiSupport [ "CC=mpicc" "CXX=mpicxx" ];
>  
>    checkPhase = ''
> -    py.test test/tst_*.py
> +    cd test
> +    rm tst_dap.py # does not fail in the nix-shell  
> +    python -m unittest tst_*.py

`${python.interpreter}` instead of `python`. This is a prerequisite for supporting non-CPython interpreters such as PyPy.
