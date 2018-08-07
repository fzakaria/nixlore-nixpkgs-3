From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, disable parallel builds on that arch.
Date: Tue, 07 Aug 2018 18:16:34 +0000
Message-ID: <44482.rc208333868@nixpkgs.nixlore.dev>
In-Reply-To: <44482.rc208330108@nixpkgs.nixlore.dev>
References: <44482@nixpkgs.nixlore.dev> <44482.rc208330108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44482#discussion_r208333868
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.2.nix b/pkgs/development/compilers/ghc/8.2.2.nix
> @@ -87,7 +87,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1z05vkpaj54xdypmaml50hgsdpw29dhbs2r7magx0cm199iw73mv";
>    };
>  
> -  enableParallelBuilding = true;
> +  # https://ghc.haskell.org/trac/ghc/ticket/15449
> +  enableParallelBuilding = !buildPlatform.isAarch64;

`buildPlatform` sounds correct since according the ticket the problem happens when _running_ multithreaded Haskell code on aarch64.
