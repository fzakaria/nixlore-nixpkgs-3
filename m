From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.options: add `optionToDoc`
Date: Sat, 02 Jan 2027 10:13:06 +0000
Message-ID: <553364.rc5121878334@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585443251@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585443251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5121878334
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102101306._ccykB2kJRiV2EHNoclnFg2ch7298A9_BkrC4k48HLU@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +    seen: type: subDocs:
> +    let
> +      name = toLower (type.name or "");
> +      desc = type.description or (type.name or "");
> +      nested = type.nestedTypes or { };
> +      mkRef = desc: {
> +        schema = {
> +          "$ref" = "#/$defs/${escapeJsonPointer desc}";

those do seem not ideal.
we could settle for documenting the limitation for now, tho we might wanna take into account changes here could be breaking for downstream use of the schemas, if the identifiers were to change.
i wonder if the fixes could combine such as to kinda cover all cases while keeping the readable identifiers in the 99% of cases?
otherwise, the first option could make for a 20/80 maybe (+ documenting / warning on the case that wouldn't be handled great yet).
