From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 23:52:54 +0000
Message-ID: <553364.rc4593343387@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585443251@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585443251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4593343387
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116235254.7Jmtbi42AFJP4yLKTTWV5iS4lq4emi5Em7_iIAXnM_4@z>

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

You mean if distinct options with identical generic descriptions collide in `$defs`, namespacing them by option path like `#/$defs/services.foo.submodule` ?
