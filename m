From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.cc: use libc++ as default c++ standard library on darwin
Date: Wed, 06 Jun 2018 18:15:07 +0000
Message-ID: <41589.rc193509566@nixpkgs.nixlore.dev>
In-Reply-To: <41589.rc193455056@nixpkgs.nixlore.dev>
References: <41589@nixpkgs.nixlore.dev> <41589.rc193455056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41589#discussion_r193509566
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -42,8 +42,14 @@ let
> [...]
>    coreutils_bin = if nativeTools then "" else getBin coreutils;
>  
> -  default_cxx_stdlib_compile = optionalString (targetPlatform.isLinux && !(cc.isGNU or false) && !nativeTools)
> -    "-isystem $(echo -n ${cc.gcc}/include/c++/*) -isystem $(echo -n ${cc.gcc}/include/c++/*)/$(${cc.gcc}/bin/gcc -dumpmachine)";
> +  default_cxx_stdlib_compile = if (targetPlatform.isLinux && !(cc.isGNU or false) && !nativeTools) then
> +      "-isystem $(echo -n ${cc.gcc}/include/c++/*) -isystem $(echo -n ${cc.gcc}/include/c++/*)/$(${cc.gcc}/bin/gcc -dumpmachine)"
> +    else if (targetPlatform.isDarwin && (cc.isClang or true) && !nativeTools && libcxx != null) then
> +      "-isystem ${libcxx}/include/c++/v1"

I might be wrong, but I think this has impact on bootstrapping the darwin stdenv.
