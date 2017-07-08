From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Sat, 08 Jul 2017 10:04:13 +0000
Message-ID: <27196.rc126279173@nixpkgs.nixlore.dev>
In-Reply-To: <27196.patch.a39cad9e8ef0@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev> <27196.patch.a39cad9e8ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#discussion_r126279173
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -323,6 +328,11 @@ stdenv.mkDerivation ({
>        done
>      ''}
>  
> +    for x in $doc/share/doc/html/src/*.html; do

Missing `mkdir -p $doc`
