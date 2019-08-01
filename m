From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Enable testing in core scientific python libraries and move to github as src
Date: Thu, 01 Aug 2019 17:41:03 +0000
Message-ID: <65344.rc309817377@nixpkgs.nixlore.dev>
In-Reply-To: <65344.patch.1681b18d78f1@nixpkgs.nixlore.dev>
References: <65344@nixpkgs.nixlore.dev> <65344.patch.1681b18d78f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65344#discussion_r309817377
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -16,21 +16,33 @@ buildPythonPackage rec {
> [...]
>  
>    NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";
>  
> -  propagatedBuildInputs = [numpy llvmlite] ++ stdenv.lib.optional (!isPy3k) funcsigs ++ stdenv.lib.optional (isPy27 || isPy33) singledispatch;
> +  propagatedBuildInputs = [
> +    numpy
> +    llvmlite
> +  ] ++ stdenv.lib.optional (!isPy3k) funcsigs

python3.3 is not available in nixpkgs, should only need to check python2.7 vs python3.5+
```suggestion
  ] ++ stdenv.lib.optionals (!isPy3k) [ funcsigs singledispatch ];
```
