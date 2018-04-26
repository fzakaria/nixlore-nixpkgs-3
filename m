From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 12:35:02 +0000
Message-ID: <39464.rc184371768@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184238294@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184238294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184371768
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -994,18 +996,38 @@ buildPhase() {
> [...]
> -    local flagsArray=(
> -        ${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}}
> -        $makeFlags ${makeFlagsArray+"${makeFlagsArray[@]}"}
> -        ${checkFlags:-VERBOSE=y} ${checkFlagsArray+"${checkFlagsArray[@]}"}
> -        ${checkTarget:-check}
> -    )
> +    if [[ -z "${foundMakefile:-}" ]]; then
> +        echo "no Makefile or custom buildPhase, doing nothing"

This and the previous one. No. Custom `buildPhase` implies custom `checkPhase` (or else it will run no tests): since you don't use `make` to build, this can't use `make` to test (in general).
