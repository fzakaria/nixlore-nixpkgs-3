From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] cc-wrapper, bintools-wrapper: Remove now unneeded `set {+,-}u`
Date: Tue, 05 Nov 2019 15:30:54 +0000
Message-ID: <72812.rc342627888@nixpkgs.nixlore.dev>
In-Reply-To: <72812.patch.42ffaf5290ec@nixpkgs.nixlore.dev>
References: <72812@nixpkgs.nixlore.dev> <72812.patch.42ffaf5290ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72812#discussion_r342627888
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
> @@ -143,7 +143,7 @@ makeCmakeFindLibs(){
>            export CMAKE_LIBRARY_PATH="$CMAKE_LIBRARY_PATH${CMAKE_LIBRARY_PATH:+:}${flag:2}"
>            ;;
>          -F*)
> -          export CMAKE_FRAMEWORK_PATH="$CMAKE_FRAMEWORK_PATH${CMAKE_FRAMEWORK_PATH:+:}${flag:2}"
> +          export CMAKE_FRAMEWORK_PATH="${CMAKE_FRAMEWORK_PATH-}${CMAKE_FRAMEWORK_PATH:+:}${flag:2}"

Doesn't CMAKE_LIBRARY_PATH and CMAKE_INCLUDE_PATH need this too?
