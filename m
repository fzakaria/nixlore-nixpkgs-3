From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get rid of gcc-cross-wrapper
Date: Mon, 01 Apr 2019 23:34:44 +0000
Message-ID: <26007.rc271087997@nixpkgs.nixlore.dev>
In-Reply-To: <26007.rc240432085@nixpkgs.nixlore.dev>
References: <26007@nixpkgs.nixlore.dev> <26007.rc240432085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26007#discussion_r271087997
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -45,6 +45,12 @@ let
>  
>    default_cxx_stdlib_compile=optionalString (targetPlatform.isLinux && !(cc.isGNU or false))
>      "-isystem $(echo -n ${cc.gcc}/include/c++/*) -isystem $(echo -n ${cc.gcc}/include/c++/*)/$(${cc.gcc}/bin/gcc -dumpmachine)";
> +
> +  dashlessTarget = stdenv.lib.replaceStrings ["-"] ["_"] targetPlatform.config;

Note to self (since I've rediscovered this multiple times): env hook roles prevent getting rid of salt. Either we make it so the wrapper scripts consume no variables, or we make propagation logic happen on the nix level.
