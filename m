From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Fri, 29 May 2020 03:48:57 +0000
Message-ID: <67338.rc432240660@nixpkgs.nixlore.dev>
In-Reply-To: <67338.rc432225365@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.rc432225365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r432240660
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
> @@ -1,50 +1,72 @@
> [...]
> +    disabled = isPyPy;
> +    
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "2a3ca855848f4bbf07fac366da77a681fcead18c0a8813d91d46302f562dc3be";
> +    };
> +  
> +    checkInputs = [ netcdf numpy ] ++(if mpiSupport then [ mpi4py openssh mpi] else []);

I doubt that `openssh` and `mpi` need to be in the `checkInputs` in the first place.
