From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make darwin builds reproducable
Date: Tue, 14 Jan 2020 18:27:54 +0000
Message-ID: <77632.rc366500734@nixpkgs.nixlore.dev>
In-Reply-To: <77632.rc366412206@nixpkgs.nixlore.dev>
References: <77632@nixpkgs.nixlore.dev> <77632.rc366412206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77632#discussion_r366500734
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
> @@ -50,13 +50,12 @@ cmakeConfigurePhase() {
> [...]
> +    cmakeFlags="-DCMAKE_OSX_ARCHITECTURES=x86_64 $cmakeFlags"
> +
>      # we never want to use the global macOS SDK
>      cmakeFlags="-DCMAKE_OSX_SYSROOT= $cmakeFlags"
>  
> -    # disable OSX deployment target
> -    # we don't want our binaries to have a "minimum" OSX version
> -    cmakeFlags="-DCMAKE_OSX_DEPLOYMENT_TARGET= $cmakeFlags"

> If not set explicitly the value is initialized by the MACOSX_DEPLOYMENT_TARGET environment variable, if set, and otherwise computed based on the host platform.

So if I understand this correctly this was equivalent to unsetting MACOSX_DEPLOYMENT_TARGET from the stdenv.
