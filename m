From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: add `optionToDoc`
Date: Sat, 02 Jan 2027 11:16:06 +0000
Message-ID: <553364.rc5122099621@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585443251@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585443251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5122099621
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

Fixed in f31d27db37a8727d81a309b2963b5c0e5bbc9876

uses `<hash8>-<description>` (matching `/nix/store/` naming) with a placeholder self-ref during hashing, so `lib.types.json` still deduplicates to one entry while distinct same-description recursive types (including nested inside one option) don't collide
