From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python-modules/protobuf:_fix_darwin_build_by_pa?= =?utf-8?q?ssing_C++_includes_exp=E2=80=A6?=
Date: Sat, 07 Jul 2018 09:18:32 +0000
Message-ID: <26709.rc200807280@nixpkgs.nixlore.dev>
In-Reply-To: <26709.rc200801266@nixpkgs.nixlore.dev>
References: <26709@nixpkgs.nixlore.dev> <26709.rc200801266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26709#discussion_r200807280
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf.nix b/pkgs/development/python-modules/protobuf.nix
> @@ -8,6 +8,9 @@ buildPythonPackage rec {
>    inherit (protobuf) name src;
>    inherit disabled doCheck;
>  
> +  # work around python distutils compiling C++ with $CC
> +  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";

This only works because stdc++ and gcc are in the same package, so it knows where to look as a fallback if the stdenv doesn't add it explicitly because $CC is used. On darwin (and any other clangStdenv) libcxx and clang are separate packages, so even if clang has the same fallback it won't find anything on it's own.

But I'm not sure how this relates to https://github.com/NixOS/nixpkgs/pull/19585, I'd expect that one would be enough. (https://github.com/NixOS/nixpkgs/pull/42074#discussion_r195866881)
