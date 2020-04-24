From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Fri, 24 Apr 2020 02:03:04 +0000
Message-ID: <75827.rc414239334@nixpkgs.nixlore.dev>
In-Reply-To: <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev> <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#discussion_r414239334
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -165,7 +192,7 @@ in buildPythonPackage rec {
>    #
>    # Also of interest: pytorch ignores CXXFLAGS uses CFLAGS for both C and C++:
>    # https://github.com/pytorch/pytorch/blob/v1.2.0/setup.py#L17
> -  NIX_CFLAGS_COMPILE = lib.optionals (numpy.blas == mkl) [ "-Wno-error=array-bounds" ];
> +  NIX_CFLAGS_COMPILE = lib.optionals mklSupport [ "-Wno-error=array-bounds" ];

As mentioned, drop the `mklSupport` attr from the top-level API, and replace it with a local variable:

```nix
mklSupport = blas.implementation == "mkl";
```
