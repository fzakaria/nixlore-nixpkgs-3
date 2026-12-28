From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: fix static build
Date: Mon, 28 Dec 2026 08:52:32 +0000
Message-ID: <607775.rc5072017345@nixpkgs.nixlore.dev>
In-Reply-To: <607775.patch.fb1f6e38247c@nixpkgs.nixlore.dev>
References: <607775@nixpkgs.nixlore.dev> <607775.patch.fb1f6e38247c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607775#discussion_r5072017345
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
> @@ -184,7 +184,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    # https://gitlab.com/gnutls/gnutls/-/merge_requests/1925
> -  disallowedReferences = lib.optional withLeancrypto leancrypto;
> +  disallowedReferences = lib.optional (withLeancrypto && !stdenv.hostPlatform.isStatic) leancrypto;
> +
> +  # TODO: remove static conditional on staging
> +  outputChecks = lib.optionalAttrs (withLeancrypto && stdenv.hostPlatform.isStatic) {
> +    out.disallowedReferences = [ leancrypto ];
> +    dev.disallowedReferences = lib.optional (!stdenv.hostPlatform.isStatic) leancrypto;

I don't understand this inner part.  It's conditioned by `isStatic` on the outside and `!isStatic` on the inside, so it never applies.
