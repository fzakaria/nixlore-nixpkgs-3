From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: wrap with openmp in LD_LIBRARY_PATH
Date: Tue, 23 Oct 2018 23:34:25 +0000
Message-ID: <48926.rc227600572@nixpkgs.nixlore.dev>
In-Reply-To: <48926.rc227587833@nixpkgs.nixlore.dev>
References: <48926@nixpkgs.nixlore.dev> <48926.rc227587833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48926#discussion_r227600572
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -82,4 +26,77 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +      then "1224dln7n8px1rk8biiggf77wjhxh8mzw0hd8zlyjm8i6j8w7i12"
> +      else "0d8ai0wi8drp071acqkm1wv6vyg12010y843y56zzi1pql81xqvx";
> +
> +    inherit meta;
> +  };
> +
> +  libvar = if stdenvNoCC.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
> +in

Why not just expose unwrapped `mkl` as attribute in `pkgs`? Then it can be overridden like any other package.
