From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Mon, 19 Nov 2018 00:07:03 +0000
Message-ID: <50527.rc234469743@nixpkgs.nixlore.dev>
In-Reply-To: <50527.rc234464965@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev> <50527.rc234464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#discussion_r234469743
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ninja/setup-hook.sh b/pkgs/development/tools/build-managers/ninja/setup-hook.sh
> @@ -48,3 +45,40 @@ ninjaInstallPhase() {
> [...]
> +        unset flagsArray
> +    fi
> +
> +    runHook postCheck
> +}
> +
> +if [ -z "$dontUseNinjaCheck" -a -z "$checkPhase" ]; then
> +    checkPhase=ninjaCheckPhase

Since `meson` depends on `ninja`, `meson` hook will run first and set the `checkPhase`.
