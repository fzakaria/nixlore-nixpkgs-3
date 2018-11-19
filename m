From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: add ctest support to setup hook
Date: Mon, 19 Nov 2018 01:00:03 +0000
Message-ID: <50323.rc234472629@nixpkgs.nixlore.dev>
In-Reply-To: <50323.patch.3b7a51bf178f@nixpkgs.nixlore.dev>
References: <50323@nixpkgs.nixlore.dev> <50323.patch.3b7a51bf178f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50323#discussion_r234472629
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
> @@ -91,6 +91,18 @@ if [ -z "$dontUseCmakeConfigure" -a -z "$configurePhase" ]; then
>      configurePhase=cmakeConfigurePhase
>  fi
>  
> +cmakeCheckPhase() {
> +    runHook preCheck
> +
> +    ctest --extra-verbose

Maybe `ctest --output-on-failure`, without `--extra-verbose`?
