From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Support fetching docker images from V2 registries
Date: Tue, 05 Dec 2017 09:25:23 +0000
Message-ID: <32248.rc154887423@nixpkgs.nixlore.dev>
In-Reply-To: <32248.rc154666902@nixpkgs.nixlore.dev>
References: <32248@nixpkgs.nixlore.dev> <32248.rc154666902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32248#discussion_r154887423
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -984,4 +984,38 @@ self: super: {
> [...]
> +    overrideCabal
> +      # Not checking because it's failing on a test that needs a data
> +      # file not included in its source distribution; this will be
> +      # removed when that is fixed
> +      ( dontCheck super.hocker )
> +      ( oldDerivation: {
> +          testToolDepends =
> +            (oldDerivation.testToolDepends or []) ++[ pkgs.nix ];

http://hackage.haskell.org/package/nix-paths-1.0.1 adds support for `nix-hash`. The paths are determined are `configure`-time by Cabal. Look at `Setup.lhs` for the implementation.
