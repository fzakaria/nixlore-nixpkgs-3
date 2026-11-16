From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 23:23:39 +0000
Message-ID: <553364.rc4593080243@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585337928@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585337928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4593080243
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116232339.I-ou7O8ia86Ziroxg58e8U5nF5mbJM6FfJgtO0a448o@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +          doc: subDocs: opt:
>            let
> -            ss = opt.type.getSubOptions opt.loc;
> +            tRes = typeToSchema' [ ] opt.type subDocs;
> +            schema =
> +              removeAttrs doc (nonStandardKeys ++ optional (doc.description == null) "description")
> +              // tRes.schema
> +              // optionalAttrs (opt ? default && isJsonValue opt.default) { default = opt.default; }

Our `isJsonValue` predicate checks `!v ? _type` and `!isDerivation v` so that attribute sets carrying `_type` are excluded from default and doesn't leak into the JSON Schema
