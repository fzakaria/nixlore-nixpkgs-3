From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: process -iframework in setup-hook
Date: Fri, 11 Oct 2019 22:49:48 +0000
Message-ID: <70997.rc334198147@nixpkgs.nixlore.dev>
In-Reply-To: <70997.rc334183700@nixpkgs.nixlore.dev>
References: <70997@nixpkgs.nixlore.dev> <70997.rc334183700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70997#discussion_r334198147
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
> @@ -124,10 +124,14 @@ addEnvHooks "$targetOffset" addCMakeParams
> [...]
>      if test -n "$isystem_seen" && test -d "$flag"; then
>        isystem_seen=
>        export CMAKE_INCLUDE_PATH="$CMAKE_INCLUDE_PATH${CMAKE_INCLUDE_PATH:+:}${flag}"
> +    elif test -n "$iframework_seen" && test -d "$flag"; then
> +      iframework_seen=
> +      export CMAKE_FRAMEWORK_PATH="$CMAKE_FRAMEWORK_PATH${CMAKE_FRAMEWORK_PATH:+:}${flag}"
>      else
>        isystem_seen=

I see, that's important. Thank you!
