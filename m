From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell ghc710x packages fixes
Date: Tue, 28 Feb 2017 15:15:04 +0000
Message-ID: <23252.rc103475349@nixpkgs.nixlore.dev>
In-Reply-To: <23252.rc103386860@nixpkgs.nixlore.dev>
References: <23252@nixpkgs.nixlore.dev> <23252.rc103386860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23252#discussion_r103475349
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
> @@ -42,6 +42,10 @@ self: super: {
>    # Build jailbreak-cabal with the latest version of Cabal.
>    jailbreak-cabal = super.jailbreak-cabal.override { Cabal = self.Cabal_1_24_2_0; };
>  
> +  gtk2hs-buildtools = super.gtk2hs-buildtools.override { Cabal = self.Cabal_1_24_2_0; };

Cabal is itself a cabal package available on hackage. GHC pins a specific version on each release and distributes it among its boot packages. gtk2hs-buildtools requires a newer major version of Cabal than the one that is pinned by GHC 7.10.x (that would be 1.22.x.x). For that reason the package fails to build at present, supplying the newer Cabal dependency fixes it.
