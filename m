From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.cc: use libc++ as default c++ standard library on darwin
Date: Wed, 06 Jun 2018 15:31:57 +0000
Message-ID: <41589.rc193455474@nixpkgs.nixlore.dev>
In-Reply-To: <41589.patch.9264e8b49b69@nixpkgs.nixlore.dev>
References: <41589@nixpkgs.nixlore.dev> <41589.patch.9264e8b49b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41589#discussion_r193455474
X-GitHub-Login: uri-canva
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

I think there's a function to get the library directory of a derivation, I forget what it was though (`getLib` maybe), and whether it should be used in this situation.
