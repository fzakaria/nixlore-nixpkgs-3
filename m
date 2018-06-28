From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update simgrid 3.19.1 -> 3.20 + parallel tests + enable darwin
Date: Thu, 28 Jun 2018 09:20:56 +0000
Message-ID: <42721.rc198771605@nixpkgs.nixlore.dev>
In-Reply-To: <42721.patch.182c1bcf509e@nixpkgs.nixlore.dev>
References: <42721@nixpkgs.nixlore.dev> <42721.patch.182c1bcf509e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42721#discussion_r198771605
X-GitHub-Login: LnL7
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

Doesn't -j0 work here, like with make?
