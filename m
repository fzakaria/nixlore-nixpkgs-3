From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: set checkPhase in setup hook
Date: Sat, 06 Jan 2018 04:46:12 +0000
Message-ID: <33311.rc160017602@nixpkgs.nixlore.dev>
In-Reply-To: <33311.rc160017484@nixpkgs.nixlore.dev>
References: <33311@nixpkgs.nixlore.dev> <33311.rc160017484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33311#discussion_r160017602
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/setup-hook.sh b/pkgs/development/tools/build-managers/meson/setup-hook.sh
> @@ -25,3 +25,17 @@ if [ -z "$dontUseMesonConfigure" -a -z "$configurePhase" ]; then
> [...]
> +    echo "meson check flags: $mesonCheckFlags"
> +    meson test $mesonCheckFlags
> +
> +    runHook postCheck
> +}
> +
> +if [ -z "$dontUseMesonCheck" -a -z "$checkPhase" ]; then
> +    setOutputFlags=

Right, I am sure why I copied it. It does not do anything even in the `configurePhase`.
