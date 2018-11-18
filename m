From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sun, 18 Nov 2018 22:30:30 +0000
Message-ID: <50527.rc234465249@nixpkgs.nixlore.dev>
In-Reply-To: <50527.rc234464965@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev> <50527.rc234464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#discussion_r234465249
X-GitHub-Login: matthewbauer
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

I think we'd have to remove the meson check phase to avoid confusion. It would probably be whichever one is set first.
