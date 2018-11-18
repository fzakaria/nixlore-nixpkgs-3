From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sun, 18 Nov 2018 22:29:40 +0000
Message-ID: <50527.rc234465218@nixpkgs.nixlore.dev>
In-Reply-To: <50527.rc234463572@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev> <50527.rc234463572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#discussion_r234465218
X-GitHub-Login: matthewbauer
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

I am hoping it has the same behavior as in make? The only difference is it is autodetected when left out in ninja.
