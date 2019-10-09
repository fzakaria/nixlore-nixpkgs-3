From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: use cmake for building.
Date: Wed, 09 Oct 2019 20:21:46 +0000
Message-ID: <70851.rc333214353@nixpkgs.nixlore.dev>
In-Reply-To: <70851.rc333213881@nixpkgs.nixlore.dev>
References: <70851@nixpkgs.nixlore.dev> <70851.rc333213881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70851#discussion_r333214353
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ispc/default.nix b/pkgs/development/compilers/ispc/default.nix
> @@ -42,25 +40,26 @@ stdenv.mkDerivation rec {
> [...]
> -    export ISPC_HOME=$PWD
> +    export ISPC_HOME=$PWD/bin
>      for target in $testedTargets
>      do
>        echo "Testing target $target"
>        echo "================================"
>        echo
> +      cd ../

Hm, I thought that would run in a subshell.  Guess I'm forgetting my shell script trivia.
