From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Support fetching docker images from V2 registries
Date: Mon, 04 Dec 2017 14:44:27 +0000
Message-ID: <32248.rc154666902@nixpkgs.nixlore.dev>
In-Reply-To: <32248.patch.6c9de3f6009f@nixpkgs.nixlore.dev>
References: <32248@nixpkgs.nixlore.dev> <32248.patch.6c9de3f6009f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32248#discussion_r154666902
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

I guess the package should declare its dependency on Nix, i.e. by depending on http://hackage.haskell.org/package/nix-paths?
