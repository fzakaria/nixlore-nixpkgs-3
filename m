From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.biopython : init at 1.68
Date: Thu, 06 Oct 2016 11:55:39 +0000
Message-ID: <19296.rc82171276@nixpkgs.nixlore.dev>
In-Reply-To: <19296.rc82170134@nixpkgs.nixlore.dev>
References: <19296@nixpkgs.nixlore.dev> <19296.rc82170134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19296#discussion_r82171276
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2056,6 +2056,35 @@ in modules // {
> [...]
> +    version = "1.68";
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/b/biopython/${name}.tar.gz";
> +      sha256 = "07qc7nz0k77y8hf8s18rscvibvm91zw0kkq7ylrhisf8vp8hkp6i";
> +    };
> +
> +    disabled = isPy3k;

The test suite resulted in several "ascii" encoding errors when I tested on python 3, so I figured it wasn't fully supported.

The submodules I personally use do work under Python 3 and tests are already disabled, so I will enable it on python 3.
