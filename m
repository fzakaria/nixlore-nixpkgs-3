From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Support fetching docker images from V2 registries
Date: Mon, 11 Dec 2017 08:35:21 +0000
Message-ID: <32248.rc156007827@nixpkgs.nixlore.dev>
In-Reply-To: <32248.rc154666902@nixpkgs.nixlore.dev>
References: <32248@nixpkgs.nixlore.dev> <32248.rc154666902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32248#discussion_r156007827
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

I would not call the `hocker`-related overrides a *blocker*. That's too strong a term, IMHO. What I can say though is that *I* won't merge the PR as-is. Other Nixpkgs maintainers may very well feel differently about it.
