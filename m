From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Fri, 29 May 2020 02:38:27 +0000
Message-ID: <67338.rc432225365@nixpkgs.nixlore.dev>
In-Reply-To: <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r432225365
X-GitHub-Login: jonringer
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

```suggestion
    checkInputs = [ netcdf numpy ] 
      ++ lib.optionals mpiSupport [ mpi4py openssh mpi ];
```
