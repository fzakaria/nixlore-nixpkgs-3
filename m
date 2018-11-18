From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sun, 18 Nov 2018 23:38:28 +0000
Message-ID: <50527.rc234468386@nixpkgs.nixlore.dev>
In-Reply-To: <50527.rc234464596@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev> <50527.rc234464596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#discussion_r234468386
X-GitHub-Login: orivej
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

It looks like no package is using `buildFlags` with ninja (and the only package using `ninjaFlags` is `otfcc`); it seems counterproductive to support `installFlags`. I'd rather remove `buildFlags` from ninja flags array, since it is not needed and it is documented as a `make` flags variable.
