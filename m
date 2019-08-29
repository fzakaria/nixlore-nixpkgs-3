From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Fixes for GHC 8.8.1
Date: Thu, 29 Aug 2019 19:00:14 +0000
Message-ID: <67709.rc319225153@nixpkgs.nixlore.dev>
In-Reply-To: <67709.rc319223688@nixpkgs.nixlore.dev>
References: <67709@nixpkgs.nixlore.dev> <67709.rc319223688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67709#discussion_r319225153
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
> @@ -82,18 +81,19 @@ self: super: {
> [...]
>      url = "https://raw.githubusercontent.com/hvr/head.hackage/master/patches/vector-th-unbox-0.2.1.6.patch";
>      sha256 = "0169yf9ms1g5mmkc5l6hpffzm34zdrqdng4df02nbdmfgba45h19";
>    });
> -  cabal-doctest = appendPatch  (doJailbreak super.cabal-doctest) (pkgs.fetchpatch {
> -    url = "https://raw.githubusercontent.com/hvr/head.hackage/master/patches/cabal-doctest-1.0.6.patch";
> -    sha256 = "0735mkxhv557pgnfvdjakkw9r85l5gy28grdwg929m26ghbf9s8j";
> -  });
> +  cabal-doctest = overrideSrc (doJailbreak super.cabal-doctest) {

Sure, I will update this.
