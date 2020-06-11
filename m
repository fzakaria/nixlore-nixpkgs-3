From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Thu, 11 Jun 2020 17:59:29 +0000
Message-ID: <67338.rc438972995@nixpkgs.nixlore.dev>
In-Reply-To: <67338.rc318167530@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.rc318167530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r438972995
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
> @@ -1,50 +1,73 @@
> [...]
> +  openssh != null
> +  && hdf5.mpi == mpi4py.mpi 
> +  && netcdf.mpi == mpi4py.mpi;
>  
> -  disabled = isPyPy;
> +let 
> +  mpiSupport = (mpi4py!=null);
> +  mpi= if mpiSupport then mpi4py.mpi else null;

```suggestion
  mpi = if mpiSupport then mpi4py.mpi else null;
```
