From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Sync all-cabal-hashes with a38a3e2
Date: Wed, 10 Jan 2018 09:47:29 +0000
Message-ID: <32096.rc160630242@nixpkgs.nixlore.dev>
In-Reply-To: <32096.rc160624666@nixpkgs.nixlore.dev>
References: <32096@nixpkgs.nixlore.dev> <32096.rc160624666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32096#discussion_r160630242
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -118,10 +118,16 @@ let
> [...]
> -  hackage2nix = name: version: self.haskellSrc2nix {
> +  all-cabal-hashes-component = name: version: pkgs.runCommand "all-cabal-hashes-component-${name}-${version}" {} ''
> +    tar --wildcards -xzvf ${all-cabal-hashes} \*/${name}/${version}/${name}.{json,cabal}
> +    mkdir -p $out
> +    mv */${name}/${version}/${name}.{json,cabal} $out
> +  '';
> +
> +  hackage2nix = name: version: let component = all-cabal-hashes-component name version; in self.haskellSrc2nix {

Otherwise `pkgs/development/haskell-modules/make-package-set.nix` is the only file that references `all-cabal-hashes` and they were updated in parallel.
