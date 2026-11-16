From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 11:55:31 +0000
Message-ID: <553364.rc4585393659@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.5f30d6b80366@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.5f30d6b80366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4585393659
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116115531.JxTBz5aXKSB5puhuUCKMzQX5cq2-6z9SWVkzULqY7dM@z>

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

`$ref` needs percent-coding as well
