From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Fri, 29 May 2020 03:50:33 +0000
Message-ID: <67338.rc432241000@nixpkgs.nixlore.dev>
In-Reply-To: <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r432241000
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
> @@ -1,50 +1,72 @@
> [...]
> +    USE_NCCONFIG="0";
> +    HDF5_DIR= lib.getDev hdf5;
> +    NETCDF4_DIR="${netcdf}";
> +    CURL_DIR="${curl.dev}";
> +    JPEG_DIR="${libjpeg.dev}";
> +    #  test for mpi first and then set
> +    # MPI_INCDIR="${mpi}/include" ;
> +    # is not necessary

Why do you add these three lines?
