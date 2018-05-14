From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: Add extra framework dirs
Date: Mon, 14 May 2018 14:59:35 +0000
Message-ID: <40442.rc187985787@nixpkgs.nixlore.dev>
In-Reply-To: <40442.rc187804953@nixpkgs.nixlore.dev>
References: <40442@nixpkgs.nixlore.dev> <40442.rc187804953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40442#discussion_r187985787
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -242,6 +242,9 @@ stdenv.mkDerivation ({
>        if [ -d "$p/lib" ]; then
>          configureFlags+=" --extra-lib-dirs=$p/lib"
>        fi
> +      if [[ -d "$p/Library/Frameworks" ]]; then

Then cc-wrapper needs to be changed too :D.
