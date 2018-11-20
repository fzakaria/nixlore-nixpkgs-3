From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix haskellPackages.fltkhs
Date: Tue, 20 Nov 2018 13:24:11 +0000
Message-ID: <50828.rc234999356@nixpkgs.nixlore.dev>
In-Reply-To: <50828.patch.06284b484b6d@nixpkgs.nixlore.dev>
References: <50828@nixpkgs.nixlore.dev> <50828.patch.06284b484b6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50828#discussion_r234999356
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -694,9 +694,12 @@ self: super: {
>    # We cannot build this package w/o the C library from <http://www.phash.org/>.
>    phash = markBroken super.phash;
> 
> -  # https://github.com/deech/fltkhs/issues/16
> -  # linking fails because the build doesn't pull in the libGLU_combined libraries
> -  fltkhs = markBroken super.fltkhs;
> +  fltkhs = let inherit (pkgs.lib) flip foldr; in foldr (f: x: f x) super.fltkhs [
> +    (flip appendConfigureFlag "-fopengl")

Please enable this flag in the generator at https://github.com/NixOS/cabal2nix/blob/master/src/Distribution/Nixpkgs/Haskell/FromCabal/Flags.hs#L14.
