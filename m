From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.cc: use libc++ as default c++ standard library on darwin
Date: Thu, 07 Jun 2018 01:41:22 +0000
Message-ID: <41589.rc193605854@nixpkgs.nixlore.dev>
In-Reply-To: <41589.rc193455474@nixpkgs.nixlore.dev>
References: <41589@nixpkgs.nixlore.dev> <41589.rc193455474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41589#discussion_r193605854
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -42,8 +42,14 @@ let
> [...]
> +  default_cxx_stdlib_compile = if (targetPlatform.isLinux && !(cc.isGNU or false) && !nativeTools) then
> +      "-isystem $(echo -n ${cc.gcc}/include/c++/*) -isystem $(echo -n ${cc.gcc}/include/c++/*)/$(${cc.gcc}/bin/gcc -dumpmachine)"
> +    else if (targetPlatform.isDarwin && (cc.isClang or true) && !nativeTools && libcxx != null) then
> +      "-isystem ${libcxx}/include/c++/v1"
> +    else
> +      "";
> +  default_cxx_stdlib_link = optionalString (targetPlatform.isDarwin && (cc.isClang or true) && !nativeTools && libcxx != null)
> +    "-L${libcxx}/lib -stdlib=libc++";

Yeah it's probably safer to use getLib here. libc++ could become multiple outputs in the future.
