From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Thu, 28 May 2020 19:45:42 +0000
Message-ID: <67338.rc432078267@nixpkgs.nixlore.dev>
In-Reply-To: <67338.rc318167924@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.rc318167924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r432078267
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
> @@ -1,50 +1,73 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "161pqb7xc9nj0dlnp6ply8c6zv68y1frq619xqfrpmc9s1932jzk";
> -  };
> +    patches=[./parallel4Detection.patch];
> +  
> +    preBuild= if mpiSupport then ''

```suggestion
    makeFlags = lib.optionals mpiSupport [ "CC=mpicc" "CXX=mpicxx" ];
```
