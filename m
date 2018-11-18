From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sun, 18 Nov 2018 22:24:01 +0000
Message-ID: <50527.rc234464965@nixpkgs.nixlore.dev>
In-Reply-To: <50527.patch.285eb9a8949a@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev> <50527.patch.285eb9a8949a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#discussion_r234464965
X-GitHub-Login: jtojnar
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

How does this interact with `meson` setup hook? First come in `nativeBuildInputs` first served?
