From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sun, 18 Nov 2018 23:58:36 +0000
Message-ID: <50527.rc234469312@nixpkgs.nixlore.dev>
In-Reply-To: <50527.rc234464596@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev> <50527.rc234464596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#discussion_r234469312
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ninja/setup-hook.sh b/pkgs/development/tools/build-managers/ninja/setup-hook.sh
> @@ -32,11 +28,12 @@ fi
> [...]
> -    installTargets="${installTargets:-install}"
> -
>      # shellcheck disable=SC2086
> -    local flagsArray=( $installTargets \
> -        $ninjaFlags "${ninjaFlagsArray[@]}")
> +    local flagsArray=(
> +        $ninjaFlags "${ninjaFlagsArray[@]}"
> +        $installFlags "${installFlagsArray[@]}"

My opinion here is that we should reuse as much of the generic builder as possible. There are definitely some uses for this (for instance with checkFlags below). I can change the doc to reflect that {build|install|check}Flags passes flags to whatever build system you are using - not just make. As meson & cmake replace autotools, I think it is important we make them just as powerful.
