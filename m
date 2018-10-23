From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: wrap with openmp in LD_LIBRARY_PATH
Date: Tue, 23 Oct 2018 22:28:59 +0000
Message-ID: <48926.rc227587833@nixpkgs.nixlore.dev>
In-Reply-To: <48926.patch.e8c645845483@nixpkgs.nixlore.dev>
References: <48926@nixpkgs.nixlore.dev> <48926.patch.e8c645845483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48926#discussion_r227587833
X-GitHub-Login: bhipple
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

I suppose this is unfriendly to overlays being able to override `mkl` versions easily.  Is there an idiomatic way to proceed?  Pass all the versions and fixed-output shas as defaulted parameters?  Seems clunky enough that I bet a user who wants to fork it will just copy the expression.
