From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Sat, 16 Sep 2017 13:40:25 +0000
Message-ID: <29396.rc139287027@nixpkgs.nixlore.dev>
In-Reply-To: <29396.rc139278694@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev> <29396.rc139278694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#discussion_r139287027
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binutils-wrapper/ld-wrapper.sh b/pkgs/build-support/binutils-wrapper/ld-wrapper.sh
> @@ -67,8 +67,16 @@ declare -a libDirs
>  declare -A libs
>  relocatable=
>  
> -# Find all -L... switches for rpath, and relocatable flags for build id.
> -if [ "$NIX_@infixSalt@_DONT_SET_RPATH" != 1 ] || [ "$NIX_@infixSalt@_SET_BUILD_ID" = 1 ]; then
> +# Two tasks:
> +#
> +#   1. Find all -L... switches for rpath, and relocatable flags for build id.

True. Good catch.
