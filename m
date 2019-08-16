From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyprof2calltree: move to python-packages
Date: Fri, 16 Aug 2019 23:38:58 +0000
Message-ID: <66712.rc314920308@nixpkgs.nixlore.dev>
In-Reply-To: <66712.patch.7d38a6281ef6@nixpkgs.nixlore.dev>
References: <66712@nixpkgs.nixlore.dev> <66712.patch.7d38a6281ef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66712#discussion_r314920308
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9780,7 +9780,7 @@ in
>  
>    pprof = callPackage ../development/tools/profiling/pprof { };
>  
> -  pyprof2calltree = pythonPackages.callPackage ../development/tools/profiling/pyprof2calltree { };
> +  pyprof2calltree = throw "pyprof2calltree can now be found in pythonPackages";

Don't do this, we still want the top-level attribute `pyprof2calltree`.
Instead do:
```
  pyprof2calltree = with python3Packages; toPythonApplication pyprof2calltree;
```
