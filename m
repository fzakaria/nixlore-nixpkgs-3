From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sun, 18 Nov 2018 22:26:51 +0000
Message-ID: <50527.rc234465105@nixpkgs.nixlore.dev>
In-Reply-To: <50527.rc234464596@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev> <50527.rc234464596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#discussion_r234465105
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

You may still have flags that you only want to go to ```ninja install``` command, though, right? This seems like the most consistent thing, otherwise there is a question of why buildFlags work with ninja but not installFlags.
