From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sun, 18 Nov 2018 19:33:52 +0000
Message-ID: <50527.rc234458395@nixpkgs.nixlore.dev>
In-Reply-To: <50527.rc234426178@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev> <50527.rc234426178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#discussion_r234458395
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ninja/setup-hook.sh b/pkgs/development/tools/build-managers/ninja/setup-hook.sh
> @@ -48,3 +45,40 @@ ninjaInstallPhase() {
> [...]
> +    if [ -z "${checkTarget:-}" ]; then
> +        if ninja -n test >/dev/null 2>&1; then
> +            checkTarget=test
> +        fi
> +    fi
> +
> +    if [ -z "${checkTarget:-}" ]; then
> +        echo "no check/test target in ${makefile:-Makefile}, doing nothing"

Thanks!
