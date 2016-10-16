From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: add C++ compiler support for distutils
Date: Sun, 16 Oct 2016 17:36:11 +0000
Message-ID: <19585.rc83555955@nixpkgs.nixlore.dev>
In-Reply-To: <19585.rc83554264@nixpkgs.nixlore.dev>
References: <19585@nixpkgs.nixlore.dev> <19585.rc83554264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19585#discussion_r83555955
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -55,6 +55,13 @@ let
> [...]
>  
> +      # Patch from http://bugs.python.org/issue1222585 adapted to work with
> +      # `patch -p1' and with last hunk removed
> +      # Upstream distutils is calling C compiler to compile C++ code, which
> +      # only works for GCC and Apple Clang. This makes distutils to call C++
> +      # compiler when needed.
> +      ./python-2.7-distutils-C++.patch
> +

How about `optional !(stdenv.cc.isGCC or false)`?
