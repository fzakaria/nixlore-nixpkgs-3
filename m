From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.fipy: init at 3.3
Date: Thu, 18 Jul 2019 19:24:46 +0000
Message-ID: <65035.rc305078270@nixpkgs.nixlore.dev>
In-Reply-To: <65035.rc305071974@nixpkgs.nixlore.dev>
References: <65035@nixpkgs.nixlore.dev> <65035.rc305071974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65035#discussion_r305078270
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4044,6 +4046,10 @@ in {
>  
>    pyspread = callPackage ../development/python-modules/pyspread { };
>  
> +  pysparse = callPackage ../development/python-modules/pysparse {
> +    blas = pkgs.openblas;

you can have additional flags such as:

```
, pkgs
, withBlas ?  false
, withMKL ? false
....
```

and then later on:
```
buildInputs = [
...
] ++ lib.optional withBlas pkgs.openblas
++ lib.optional withMKL pkgs.mkl;
```

but, you can set them to be true when calling the package
```
fipy = callPackage .... { withMKL = true; }
```

really just depends on how to you want to structure injecting those options.
