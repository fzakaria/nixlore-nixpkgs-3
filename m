From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update simgrid 3.19.1 -> 3.20 + parallel tests + enable darwin
Date: Thu, 28 Jun 2018 09:36:56 +0000
Message-ID: <42721.rc198777716@nixpkgs.nixlore.dev>
In-Reply-To: <42721.rc198771605@nixpkgs.nixlore.dev>
References: <42721@nixpkgs.nixlore.dev> <42721.rc198771605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42721#discussion_r198777716
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
> @@ -83,13 +83,21 @@ stdenv.mkDerivation rec {
> [...]
> +    if [ "$enableParallelBuilding" = 1 ]; then
> +      if [ ''${NIX_BUILD_CORES:-0} = 0 ]; then
> +        NB_CORES="$(nproc)"
> +      else
> +        NB_CORES="$NIX_BUILD_CORES"
> +      fi
> +    fi
> +    ctest -j $NB_CORES --output-on-failure -E smpi-replay-multiple

I'm not sure, nothing is specified for "0" value in the ctest documentation (https://cmake.org/cmake/help/v3.0/manual/ctest.1.html), so I did it this way.
