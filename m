From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 20:16:49 +0000
Message-ID: <553364.rc4590996772@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585393659@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585393659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4590996772
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116201649.SsPrad5tuA8lvzqfnJjCfShPk79h6qXnixisWRDgpmY@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +    || (t == "list" && all isJsonValue v)
> +    || (
> +      t == "set" && !isDerivation v && !isStringLike v && !v ? _type && all isJsonValue (attrValues v)
> +    );
> +
> +  flattenAnyOf = list: unique (concatMap (s: if s ? anyOf then flattenAnyOf s.anyOf else [ s ]) list);
> +
> +  escapeJsonPointer = replaceStrings [ "~" "/" ] [ "~0" "~1" ];

Fixed in b8604bf5f45cb0e19e9fa8723130b6897cd1156a
