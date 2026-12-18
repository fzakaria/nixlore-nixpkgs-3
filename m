From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verus: init at 0.2026.12.13.c2ee748
Date: Fri, 18 Dec 2026 00:24:35 +0000
Message-ID: <595697.rc4971179739@nixpkgs.nixlore.dev>
In-Reply-To: <595697.rc4970227496@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.rc4970227496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4971179739
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218002435.054FLpaBjn_TL9Pt6fJTTCWCiCoIQaQTXDQ3YirmEcw@z>

> diff --git a/pkgs/by-name/cv/cvc5/package.nix b/pkgs/by-name/cv/cvc5/package.nix
> @@ -48,7 +49,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # Bug fixes from the cvc5 source tree
> +    (symfpu.overrideAttrs {
> +      postPatch = ''
> +        for p in ${finalAttrs.src}/cmake/deps-utils/symfpu-*.patch; do
> +          patch -p1 < "$p"
> +        done
> +      '';
> +    })

I'm going to deal with this in a separate PR since it also involves changes to `isabelle`. For now I removed the commits that aren't directly necessary for `verus`
