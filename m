From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [WIP] mingw-w64 for haskell cross compilation with ghc.
Date: Thu, 22 Mar 2018 11:35:34 +0000
Message-ID: <37254.rc176388214@nixpkgs.nixlore.dev>
In-Reply-To: <37254.patch.461b7bb9813a@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev> <37254.patch.461b7bb9813a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254#discussion_r176388214
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -268,6 +278,28 @@ stdenv.mkDerivation ({
> [...]
> +        if [ -d "$p/include" ]; then
> +          setupConfigureFlags+=" --extra-include-dirs=$p/include"
> +        fi
> +        if [ -d "$p/lib" ]; then
> +          setupConfigureFlags+=" --extra-lib-dirs=$p/lib"
> +        fi
> +      done
> +      ${nativeGhcCommand}-pkg --${packageDbFlag}="$setupPackageConfDir" recache

:+1:
