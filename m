From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.options: add `optionToDoc`
Date: Sat, 02 Jan 2027 00:31:09 +0000
Message-ID: <553364.rc5119741417@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585443251@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585443251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5119741417
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

collisions only happen between distinct recursive types sharing the same description, whereas keying by description lets `lib.types.json` share one `#//JSON%20value` entry instead of duplicating it per option. documented this trade-off in 5f30d6b803663b3f325efeb7385ef28025f8ee29 for now
