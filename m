From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sun, 18 Nov 2018 23:54:12 +0000
Message-ID: <50527.rc234469094@nixpkgs.nixlore.dev>
In-Reply-To: <50527.rc234463876@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev> <50527.rc234463876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#discussion_r234469094
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ninja/setup-hook.sh b/pkgs/development/tools/build-managers/ninja/setup-hook.sh
> @@ -48,3 +45,40 @@ ninjaInstallPhase() {
> [...]
>      installPhase=ninjaInstallPhase
>  fi
> +
> +ninjaCheckPhase() {
> +    runHook preCheck
> +
> +    if [ -z "${checkTarget:-}" ]; then
> +        if ninja -n test >/dev/null 2>&1; then

Thanks!
