From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: Don't add host-suffix to fixed-output derivations names
Date: Mon, 09 Jul 2018 17:57:10 +0000
Message-ID: <33589.rc201093421@nixpkgs.nixlore.dev>
In-Reply-To: <33589.patch.218d4dc154fa@nixpkgs.nixlore.dev>
References: <33589@nixpkgs.nixlore.dev> <33589.patch.218d4dc154fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33589#discussion_r201093421
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -168,7 +173,11 @@ rec {
> [...]
>            # TODO(@oxij): remove this assert when something like NixOS/nix#1771 gets merged into nix.
>            name = assert validity.handled; name + lib.optionalString
> -            (stdenv.hostPlatform != stdenv.buildPlatform)
> +            # Fixed-output derivations like source tarballs shouldn't get a host
> +            # suffix. But we have some weird ones with run-time deps that are
> +            # just used for their side-affects. Those might as well since the
> +            # hash can't be the same. See #32986.
> +            (stdenv.hostPlatform != stdenv.buildPlatform && runtimeSensativeIfFixedOutput)

@edolstra this is the `&&` I'm referring to.
