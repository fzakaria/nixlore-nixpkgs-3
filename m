From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wafHook: allow overriding phases and disabling of cross flags
Date: Sun, 09 Feb 2020 07:05:30 +0000
Message-ID: <79593.rc376760459@nixpkgs.nixlore.dev>
In-Reply-To: <79593.patch.03ffda3d1e5d@nixpkgs.nixlore.dev>
References: <79593@nixpkgs.nixlore.dev> <79593.patch.03ffda3d1e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79593#discussion_r376760459
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/wafHook/setup-hook.sh b/pkgs/development/tools/build-managers/wafHook/setup-hook.sh
> @@ -11,17 +11,23 @@ wafConfigurePhase() {
> [...]
>  
>      local flagsArray=(
> -        @crossFlags@
>          "${flagsArray[@]}"
>          $wafConfigureFlags "${wafConfigureFlagsArray[@]}"
>          ${configureTargets:-configure}
>      )
> +    if [ -z "${dontAddWafCrossFlags:-}" ]; then

I didn't see an existing convention for this name, so I made a waf specific one. Would `dontAddCrossFlags` be better?
