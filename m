From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Support fetching docker images from V2 registries
Date: Mon, 11 Dec 2017 16:24:03 +0000
Message-ID: <32248.rc156122902@nixpkgs.nixlore.dev>
In-Reply-To: <32248.rc154666902@nixpkgs.nixlore.dev>
References: <32248@nixpkgs.nixlore.dev> <32248.rc154666902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32248#discussion_r156122902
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

Okay, thanks for clarifying!

I'd like to clarify my understanding of `nix-paths` (would you accept a PR adding a README.md with anything I learn? That may help newcomers and provide a reference to point people at).

I see now that `Setup.lhs` discovers the absolute path to, say, `nix-hash` using `lookupProgram` which is great because if `nix-hash` is not available, it becomes a compile-time error and not a run-time error (I think this is great, btw, I wish this were more easily discovered!) Doing this removes the need for the `wrapProgram` invocations but it does require that `nix-paths` is included in the `buildInputs` of `hocker`'s derivation (as a build-time _and_ run-time dependency). Do I have this right?

Additionally, I think the generated derivation for the `nix-paths` hackage package only includes the Nix package in the `nativeBuildInputs`; shouldn't it be in the `propagatedBuildInputs` so that the same Nix used as a build-time dependency is included in the run-time closure of any program that depends on `nix-paths`?

Also, the generated derivation for the `nix-paths` hackage package restricts the hydra build to Linux: `hydraPlatforms = [ "i686-linux" "x86_64-linux" ];` what's the reason for this? `hocker` is usable on Darwin systems, will the `hydraPlatforms` line prevent `hocker` from being integrated on a Darwin worker?
