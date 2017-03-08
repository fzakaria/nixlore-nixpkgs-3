From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: use GHCJS to build Setup.hs for GHCJS packages
Date: Wed, 08 Mar 2017 12:45:47 +0000
Message-ID: <23614.rc104908980@nixpkgs.nixlore.dev>
In-Reply-To: <23614.rc104866089@nixpkgs.nixlore.dev>
References: <23614@nixpkgs.nixlore.dev> <23614.rc104866089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23614#discussion_r104908980
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -106,22 +106,22 @@ let
>    crossCabalFlagsString =
>      stdenv.lib.optionalString isCross (" " + stdenv.lib.concatStringsSep " " crossCabalFlags);
>  
> -  defaultConfigureFlags = [
> +  defaultConfigureFlags = flatten [

It is a refactoring unrelated to the change, so I'm going to take it out.

Just for elaboration: The motivation (as mentioned in the PR) is that if one adds a flag to `defaultConfigureFlags` that is conditional on `isGhcjs` with `optionalString`, a reasonable expectation, IMHO, would be that only GHCJS package derivations change and have to be rebuilt. This is not the case, since the flags are joined by `concatStringsSep " "`, every empty string contributes a additional space char. Oversensitive builder scripts are a problem in general, but here it seemed especially desirable to be able to change for example the default configuration for GHCJS packages without having to rebuild the whole GHC package sets, too, for really no good reason.

Now that I think again about it, it would probably be less invasive and more robust, to use a different function than `concatStringsSep` to achieve the same effect.
