From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Mon, 12 Feb 2018 08:29:25 +0000
Message-ID: <34645.rc167487843@nixpkgs.nixlore.dev>
In-Reply-To: <34645.patch.cb5453e13a56@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.patch.cb5453e13a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r167487843
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -89,6 +89,10 @@ let
>        # compiler when needed.
>        ./python-2.7-distutils-C++.patch
>  
> +    ] ++ [
> +
> +      # Don't use pass host PYTHONPATH to build python
> +      #./cross-compile.patch

probably remove the patch then?
