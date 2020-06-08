From: "mamueller" <mamueller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Mon, 08 Jun 2020 16:35:17 +0000
Message-ID: <67338.rc436841267@nixpkgs.nixlore.dev>
In-Reply-To: <67338.rc318167076@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.rc318167076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r436841267
X-GitHub-Login: mamueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
> @@ -1,50 +1,73 @@
>  { stdenv, buildPythonPackage, fetchPypi, isPyPy, pytest
> -, numpy, zlib, netcdf, hdf5, curl, libjpeg, cython, cftime
> -}:
> -buildPythonPackage rec {
> -  pname = "netCDF4";
> -  version = "1.5.1.2";
> +, numpy, zlib, netcdf, hdf5, curl, libjpeg, cython, cftime 
> +,mpi4py ? null, openssh ? null}:

I overlooked this request. So I removed the extra indentation and rebased again.
I have to admit that I am not too familiar with the pull requests workflow, so I apologize for any confusion I might have created by going about it in a roundabout way.
