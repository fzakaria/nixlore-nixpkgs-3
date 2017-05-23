From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get rid of gcc-cross-wrapper
Date: Tue, 23 May 2017 02:52:10 +0000
Message-ID: <26007.rc117887737@nixpkgs.nixlore.dev>
In-Reply-To: <26007.rc117882547@nixpkgs.nixlore.dev>
References: <26007@nixpkgs.nixlore.dev> <26007.rc117882547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26007#discussion_r117887737
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -162,87 +166,87 @@ stdenv.mkDerivation {
> [...]
> -      export real_cc=cc
> -      export real_cxx=c++
> +      export real_cc=${prefix}cc
> +      export real_cxx=${prefix}c++
>        export default_cxx_stdlib_compile="${
> -        if stdenv.isLinux && !(cc.isGNU or false)
> -          then "-isystem $(echo -n ${cc.gcc}/include/c++/*) -isystem $(echo -n ${cc.gcc}/include/c++/*)/$(${cc.gcc}/bin/gcc -dumpmachine)"
> +        if targetPlatform.isLinux && !(cc.isGNU or false)

Ah! but this is not the `or` function (which also exists!) but the `or` operator providing a fallback if `isGNU` isn't present in the attribute set.

[N.B. this `or` works analogously to the `?` in a function pattern (`{ x ? foo }: bar`). I want to make an RFC so both are deprecated and `??` is used instead. `?` in an expression is unrelated and would stay the same.]
