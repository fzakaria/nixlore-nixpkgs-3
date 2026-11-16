From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 12:08:20 +0000
Message-ID: <553364.rc4585512630@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.5f30d6b80366@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.5f30d6b80366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4585512630
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116120820.p4NN_MTgpNjJ2THsudCEPwWhnncfjvxGEH0-KorR4yY@z>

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

this types `functionTo a` as `a`, rather than treating it as other nix types (like package) without a native representation in JSON Schema
