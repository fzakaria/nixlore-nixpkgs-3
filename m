From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: Don't add host-suffix to fixed-output derivations names
Date: Mon, 08 Jan 2018 07:10:48 +0000
Message-ID: <33589.rc160083022@nixpkgs.nixlore.dev>
In-Reply-To: <33589.rc160082800@nixpkgs.nixlore.dev>
References: <33589@nixpkgs.nixlore.dev> <33589.rc160082800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33589#discussion_r160083022
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -131,9 +132,19 @@ rec {
> [...]
> -            ("-" + stdenv.hostPlatform.config);
> +          name =
> +            let
> +              # Fixed-output derivations like source tarballs shouldn't get a
> +              # host suffix. See #32986.
> +              isHostSensitive =
> +                stdenv.hostPlatform != stdenv.buildPlatform &&
> +                (builtins.length buildInputs != 0 ||

Technically, even that isn't always *necessarily* true. Yes, any of those deps mean we now need host- or target-platform-specific hashes, but for pre-built stuff (bootstrapping, proprietary, etc) we do just that. So I suppose pre-built stuff could have such deps. But unless all transitive deps were also fixed-output, it would be a total pain to keep the hash correct.

In practice, for the platform-specific deps we do use, run-time deps are hooked up in a downstream deriving, e.g. with `substituteAll` or `makeWrapper`, so I don't there's a practical reason not to have that assertion. But it would be fine to leave it for a separate PR if you like, as it might require fixing miscategorized deps / is a separate issue from this one.
