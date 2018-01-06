From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: set checkPhase in setup hook
Date: Sat, 06 Jan 2018 05:49:59 +0000
Message-ID: <33311.rc160018547@nixpkgs.nixlore.dev>
In-Reply-To: <33311.rc160017523@nixpkgs.nixlore.dev>
References: <33311@nixpkgs.nixlore.dev> <33311.rc160017523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33311#discussion_r160018547
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/setup-hook.sh b/pkgs/development/tools/build-managers/meson/setup-hook.sh
> @@ -25,3 +25,17 @@ if [ -z "$dontUseMesonConfigure" -a -z "$configurePhase" ]; then
> [...]
>      configurePhase=mesonConfigurePhase
>  fi
> +
> +mesonCheckPhase() {
> +    runHook preCheck
> +
> +    echo "meson check flags: $mesonCheckFlags"
> +    meson test $mesonCheckFlags

Removed. In the future we would probably want to use `checkTarget` like triton [does](https://github.com/triton/triton/blob/0e7cdad3be0998a8df82bdd0b76b187a1ff557be/pkgs/all-pkgs/m/meson/setup-hook.sh#L50) but that would require changes to [ninja setup hook](https://github.com/triton/triton/blob/0e7cdad3be0998a8df82bdd0b76b187a1ff557be/pkgs/all-pkgs/n/ninja/setup-hook.sh#L37-L47) as well.
