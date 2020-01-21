From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pymetno: init at 0.5.0
Date: Tue, 21 Jan 2020 02:04:22 +0000
Message-ID: <78132.rc368782315@nixpkgs.nixlore.dev>
In-Reply-To: <78132.patch.66983e080c22@nixpkgs.nixlore.dev>
References: <78132@nixpkgs.nixlore.dev> <78132.patch.66983e080c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78132#discussion_r368782315
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymetno/default.nix b/pkgs/development/python-modules/pymetno/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "PyMetno";
> +  version = "0.5.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "e532544495200210407e3d68f719c271435da6f3bfe696e708b1d5d603a21948";
> +  };

```
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
Finished executing setuptoolsCheckPhase
/nix/store/lkll7y216pk69jl93kizxgmi9hnpv5wy-python3.7-PyMetno-0.5.0
```

no tests packages in pypi sdist, please fetch from github.

Tests are critical to ensuring the package isn't broken.
