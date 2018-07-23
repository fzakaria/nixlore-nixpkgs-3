From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Mon, 23 Jul 2018 10:19:27 +0000
Message-ID: <32629.rc204350698@nixpkgs.nixlore.dev>
In-Reply-To: <32629.patch.981458aaada0@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev> <32629.patch.981458aaada0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#discussion_r204350698
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -246,14 +285,14 @@ stdenv.mkDerivation ({
>  
>    postPatch = optionalString jailbreak ''
>      echo "Run jailbreak-cabal to lift version restrictions on build inputs."
> -    ${jailbreak-cabal}/bin/jailbreak-cabal ${pname}.cabal
> +    ${stdenv.lib.getBin jailbreak-cabal}/bin/jailbreak-cabal ${pname}.cabal

It's not needed to call the `getBin` here. The rule of multiple outputs is that `${foo}/bin/bar` will always, always do the right thing.
