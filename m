From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] verus: init at 0.2026.12.06.d8ac11a
Date: Thu, 17 Dec 2026 22:38:38 +0000
Message-ID: <595697.rc4970227496@nixpkgs.nixlore.dev>
In-Reply-To: <595697.patch.43f9b3ed86c8@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.patch.43f9b3ed86c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4970227496
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223838.Rn_QsLjCVe6pG0dgHSsOhs01KujP6F3LU86lx24SUxM@z>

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

Why don't you incorporate the patch directly into `symfpu`? According to the contribution guides, we should generally avoid using `overrideAttrs` within `nixpkgs`, as it significantly increases Nix's evaluation time.
