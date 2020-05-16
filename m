From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ethereum updates
Date: Sat, 16 May 2020 00:01:18 +0000
Message-ID: <87872.rc426093325@nixpkgs.nixlore.dev>
In-Reply-To: <87872.rc425925307@nixpkgs.nixlore.dev>
References: <87872@nixpkgs.nixlore.dev> <87872.rc425925307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87872#discussion_r426093325
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
> @@ -56,14 +56,9 @@ stdenv.mkDerivation rec {
> [...]
> -    for i in ./scripts/*.py; do
> -      patchShebangs "$i"
> -    done
> -    for i in ./test/*.sh; do
> -      patchShebangs "$i"
> +    for i in ./scripts/*.sh ./scripts/*.py ./test/*.sh; do
> +      substituteInPlace "$i" --replace '#!/usr/bin/env' '#!${coreutils}/bin/env' \
> +                             --replace '#! /usr/bin/env' '#!${coreutils}/bin/env' ;

OK, it works when I restore the previous definition.
