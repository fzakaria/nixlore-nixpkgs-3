From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 20:11:56 +0000
Message-ID: <553364.rc4590943075@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585512630@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585512630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4590943075
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116201156.F8ee5fN6QhGrQacdL___O7bgq30qJeDtxwfLucBiYIk@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +                additionalProperties = freeform;
> +              };
> +              defs = (subDocs.defs or { }) // (if ffRes != null then ffRes.defs else { });
> +              referenced = (subDocs.referenced or [ ]) ++ (if ffRes != null then ffRes.referenced else [ ]);
>              }
> -        // optionalAttrs (opt ? relatedPackages && opt.relatedPackages != null) {
> -          inherit (opt) relatedPackages;
> +          else if nested ? elemType then

Fixed in b8604bf5f45cb0e19e9fa8723130b6897cd1156a
