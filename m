From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [WIP] mingw-w64 for haskell cross compilation with ghc.
Date: Sat, 17 Mar 2018 15:46:37 +0000
Message-ID: <37254.rc175261654@nixpkgs.nixlore.dev>
In-Reply-To: <37254.patch.461b7bb9813a@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev> <37254.patch.461b7bb9813a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254#discussion_r175261654
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -116,13 +118,17 @@ let
> [...]
>      "--with-ld=${stdenv.cc.bintools.targetPrefix}ld"
> -    "--with-hsc2hs=${nativeGhc}/bin/hsc2hs" # not cross one
> +    # use the one that comes with the cross compiler.
> +    "--with-hsc2hs=${ghc.targetPrefix}hsc2hs"
>      "--with-strip=${stdenv.cc.bintools.targetPrefix}strip"
> -  ] ++ (if isHaLVM then [] else ["--hsc2hs-options=--cross-compile"]);
> +  ] ++ (if isHaLVM then [] else ["--hsc2hs-option=--cross-compile"
> +                                 "--hsc2hs-option=--via-asm"]);

`--via-asm` is a rather recent feature in `hsc2hs` that is part of ghc > 8.4
