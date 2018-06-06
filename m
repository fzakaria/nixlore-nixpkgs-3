From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.cc: use libc++ as default c++ standard library on darwin
Date: Wed, 06 Jun 2018 23:39:42 +0000
Message-ID: <41589.rc193590996@nixpkgs.nixlore.dev>
In-Reply-To: <41589.rc193455056@nixpkgs.nixlore.dev>
References: <41589@nixpkgs.nixlore.dev> <41589.rc193455056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41589#discussion_r193590996
X-GitHub-Login: uri-canva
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

I personally would have preferred passing `libcxx` only from `all-packages.nix`'s `clang`. My interest is in having `nix-env -iA clang` install a working clang on darwin. I understand that when using clang from within nixpkgs the right flags are threaded through via the hooks and environment variables.

But it didn't seem like `nix-env -iA clang` was installing that clang at all, at least `builtins.trace` showed that wasn't getting evaluated at all. I'm a bit confused on how `nix-env -iA` finds the derivations to install.
