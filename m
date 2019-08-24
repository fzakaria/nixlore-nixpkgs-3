From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Sat, 24 Aug 2019 21:38:32 +0000
Message-ID: <67338.rc317375109@nixpkgs.nixlore.dev>
In-Reply-To: <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r317375109
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
> @@ -1,50 +1,73 @@
> [...]
> +    # is not necessary
> +    
> +    passthru = {
> +      mpiSupport = mpiSupport;
> +      inherit mpi;
> +    }; 
> +    meta = with stdenv.lib; {
> +      description = "Interface to netCDF library (versions 3 and 4) with support for parallel IO";

I do not think the description should change from the previous implementation.
