From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.callCabal2nix: accept extraCabal2nixOptions argument
Date: Mon, 02 Jul 2018 22:20:15 +0000
Message-ID: <42658.rc199637206@nixpkgs.nixlore.dev>
In-Reply-To: <42658.patch.80549209f68f@nixpkgs.nixlore.dev>
References: <42658@nixpkgs.nixlore.dev> <42658.patch.80549209f68f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42658#discussion_r199637206
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -161,13 +161,15 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
>          src = if pkgs.lib.canCleanSource src
>                  then pkgs.lib.cleanSourceWith { inherit src filter; }
>                else src;
> -      };
> -    in overrideCabal (callPackageKeepDeriver expr args) (orig: {
> +      } // haskellSrc2nixArgs);
> +      callPackageArgs = filterAttrs (name: v: name != "extraCabal2nixOptions") args;
> +      haskellSrc2nixArgs = filterAttrs (name: v: name == "extraCabal2nixOptions") args;

You could just `inherit` it in the definition of `expr`.
