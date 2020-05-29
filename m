From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Fri, 29 May 2020 02:39:18 +0000
Message-ID: <67338.rc432225547@nixpkgs.nixlore.dev>
In-Reply-To: <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r432225547
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
> @@ -1,50 +1,72 @@
> [...]
> +    };
> +  
> +    checkInputs = [ netcdf numpy ] ++(if mpiSupport then [ mpi4py openssh mpi] else []);
> +  
> +    buildInputs = [
> +      cython 
> +      mpi 
> +    ];

cython needs to be executed, should go in nativebuildinputs
```suggestion
    nativeBuildInputs = [
      cython
    ];
    
    buildInputs = [
      mpi 
    ];
```
