From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix haskellPackages.fltkhs
Date: Tue, 20 Nov 2018 16:32:48 +0000
Message-ID: <50828.rc235076672@nixpkgs.nixlore.dev>
In-Reply-To: <50828.rc234999356@nixpkgs.nixlore.dev>
References: <50828@nixpkgs.nixlore.dev> <50828.rc234999356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50828#discussion_r235076672
X-GitHub-Login: chris-martin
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

Done - https://github.com/NixOS/cabal2nix/pull/388
