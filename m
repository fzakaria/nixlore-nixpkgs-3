From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sun, 18 Nov 2018 22:15:18 +0000
Message-ID: <50527.rc234464596@nixpkgs.nixlore.dev>
In-Reply-To: <50527.patch.285eb9a8949a@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev> <50527.patch.285eb9a8949a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#discussion_r234464596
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

Ninja does not have any flags that would be useful with the install target. I'd revert the change to `glib/setup-hook.sh` and remove this line, as it may break other setup hooks too.
