From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Support fetching docker images from V2 registries
Date: Mon, 04 Dec 2017 20:02:55 +0000
Message-ID: <32248.rc154759828@nixpkgs.nixlore.dev>
In-Reply-To: <32248.rc154666902@nixpkgs.nixlore.dev>
References: <32248@nixpkgs.nixlore.dev> <32248.rc154666902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32248#discussion_r154759828
X-GitHub-Login: ixmatus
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

The only utility from the hocker package that depends on Nix (other than the tests) is `docker2nix`; I think that's clear enough for now. I agree that a build-time dependency on Nix is better than a run-time dependency, so thank you for pointing me at `nix-paths`. Here are my reasons why I don't think we should gate this PR on that, though:

- I don't entirely understand how `nix-paths` works; it looks like it has magic constants in it but I don't understand where those come from; a minimal README.md for the project would help a lot I think (note that if you explain it all to me, I'm also happy to submit a PR with a README.md contribution)
- The utility that we need for `docker2nix` is `nix-hash`, which is not provided by `nix-paths`. I can submit a PR to fix that but I don't think we should gate this PR on that and I also want to understand how `nix-paths` works first before contributing more functionality
