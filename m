From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sun, 18 Nov 2018 21:51:41 +0000
Message-ID: <50527.rc234463572@nixpkgs.nixlore.dev>
In-Reply-To: <50527.patch.285eb9a8949a@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev> <50527.patch.285eb9a8949a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#discussion_r234463572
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

I don't think there is a practical difference between setting `-l` to `$buildCores` and `$NIX_BUILD_CORES`, but conceptually `-l` specifies a system-wide limit and should be the same for all builds, whereas different builds can have different build-local limits set with `-j`.
