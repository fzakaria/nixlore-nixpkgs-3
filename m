From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell infra: Fix cross compilation to work with new system
Date: Sat, 24 Jun 2017 00:46:41 +0000
Message-ID: <26799.rc123866018@nixpkgs.nixlore.dev>
In-Reply-To: <26799.r46114733@nixpkgs.nixlore.dev>
References: <26799@nixpkgs.nixlore.dev> <26799.r46114733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26799#discussion_r123866018
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.1.nix b/pkgs/development/compilers/ghc/8.2.1.nix
> @@ -32,33 +61,111 @@ in stdenv.mkDerivation (rec {
> [...]
> +    "--with-gmp-includes=${__targetPackages.gmp.dev}/include"
> +    "--with-gmp-libraries=${__targetPackages.gmp.out}/lib"
> +  ] ++ stdenv.lib.optionals (targetPlatform == hostPlatform && targetPlatform.isDarwin) [
> +    "--with-iconv-includes=${__targetPackages.libiconv}/include"
> +    "--with-iconv-libraries=${__targetPackages.libiconv}/lib"
> +  ] ++ stdenv.lib.optionals (targetPlatform != hostPlatform) [
> +
> +    # TODO: next rebuild make these unconditional

Just open this against staging and do it now IMO
