From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] purescript: fix purescript derivation using easy-purescript-nix
Date: Wed, 20 Mar 2019 13:34:41 +0000
Message-ID: <57927.rc267339060@nixpkgs.nixlore.dev>
In-Reply-To: <57927.patch.5aaf79d189a5@nixpkgs.nixlore.dev>
References: <57927@nixpkgs.nixlore.dev> <57927.patch.5aaf79d189a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57927#discussion_r267339060
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +# from justinwoo/easy-purescript-nix
> +# https://github.com/justinwoo/easy-purescript-nix/blob/d383972c82620a712ead4033db14110497bc2c9c/purs.nix
> +
> +let
> +  dynamic-linker = pkgs.stdenv.cc.bintools.dynamicLinker;
> +
> +  patchelf = libPath :
> +    if pkgs.stdenv.isDarwin

```suggestion
    if stdenv.isDarwin
```
