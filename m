From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: wrap with openmp in LD_LIBRARY_PATH
Date: Mon, 05 Nov 2018 04:45:45 +0000
Message-ID: <48926.rc230633368@nixpkgs.nixlore.dev>
In-Reply-To: <48926.patch.e8c645845483@nixpkgs.nixlore.dev>
References: <48926@nixpkgs.nixlore.dev> <48926.patch.e8c645845483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48926#discussion_r230633368
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -71,8 +74,6 @@ in buildPythonPackage rec {
>      inherit blasImplementation cfg;
>    };
>  
> -  doCheck = blasImplementation != "mkl";

Numpy actualy passes all of its test cases with `mkl` as its `blas` implementation.
