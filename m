From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Wed, 15 Jan 2020 19:38:37 +0000
Message-ID: <76349.rc367068674@nixpkgs.nixlore.dev>
In-Reply-To: <76349.patch.7d67db391991@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev> <76349.patch.7d67db391991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r367068674
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -454,17 +462,48 @@ stdenv.mkDerivation ({
> [...]
> +        libraryHaskellDepends
> +        libraryPkgconfigDepends
> +        librarySystemDepends
> +        libraryToolDepends
> +        pkgconfigDepends
> +        setupHaskellDepends
> +        ;
> +    } // stdenv.lib.optionalAttrs doCheck {

I don't think this needs to be optional given we are calculating regardless of whether doCheck / doBenchmark is on.
