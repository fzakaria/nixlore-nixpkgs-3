From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sun, 18 Nov 2018 23:59:04 +0000
Message-ID: <50527.rc234469347@nixpkgs.nixlore.dev>
In-Reply-To: <50527.rc234463572@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev> <50527.rc234463572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#discussion_r234469347
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ninja/setup-hook.sh b/pkgs/development/tools/build-managers/ninja/setup-hook.sh
> @@ -1,26 +1,22 @@
> [...]
>  
> -        # shellcheck disable=SC2086
> -        local flagsArray=( \
> -            -j"$buildCores" -l"$NIX_BUILD_CORES" \
> -            $ninjaFlags "${ninjaFlagsArray[@]}" \
> -            $buildFlags "${buildFlagsArray[@]}")
> +    local flagsArray=(
> +        -j$buildCores -l$buildCores

There is no change in behaviour, but there is also no need to change `-l$NIX_BUILD_CORES` to `-l$buildCores`. I don't want to see `-l1` in the command line because `-l` should be equal to the total number of busy cores across all concurrent builds; it's value should not be affected by the level of parallelism of a particular build.
