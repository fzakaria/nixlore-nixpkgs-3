From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Fri, 29 May 2020 02:40:50 +0000
Message-ID: <67338.rc432225947@nixpkgs.nixlore.dev>
In-Reply-To: <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r432225947
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
> @@ -1,50 +1,72 @@
> [...]
> +    passthru = {
> +      mpiSupport = mpiSupport;
> +      inherit mpi;
> +    }; 
> +    meta = with stdenv.lib; {
> +      description = "Interface to netCDF library (versions 3 and 4)";
> +      homepage = https://pypi.python.org/pypi/netCDF4;
> +      license = licenses.free;  # Mix of license (all MIT* like)

please add yourself as a maintainer
