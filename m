From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python-modules/protobuf:_fix_darwin_build_by_pa?= =?utf-8?q?ssing_C++_includes_exp=E2=80=A6?=
Date: Sat, 07 Jul 2018 03:35:16 +0000
Message-ID: <26709.rc200801266@nixpkgs.nixlore.dev>
In-Reply-To: <26709.patch.9ea503fa5576@nixpkgs.nixlore.dev>
References: <26709@nixpkgs.nixlore.dev> <26709.patch.9ea503fa5576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26709#discussion_r200801266
X-GitHub-Login: matthewbauer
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

I have hit this in a few places now (and this does indeed fix it). But, this is so weird that it only happens on Darwin. Could it be an LLVM thing? Maybe we could do this globally in LLVM's flags so that we don't have to hack around it so much.

/cc @lnl7 @ericson2314
