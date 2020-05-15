From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ethereum updates
Date: Fri, 15 May 2020 22:20:07 +0000
Message-ID: <87872.rc426071130@nixpkgs.nixlore.dev>
In-Reply-To: <87872.rc425925307@nixpkgs.nixlore.dev>
References: <87872@nixpkgs.nixlore.dev> <87872.rc425925307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87872#discussion_r426071130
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

It would be nice to fix the aesthetic discrepancy upstream, but until that's done, this code works. I could also try again with just `patchShebangs "$i"`, since the actual big change that broke the build was the transition from python2 to python3, and this was twiddling I did before I understood the issue.
