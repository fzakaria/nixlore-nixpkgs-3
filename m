From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.options: add `optionToDoc`
Date: Sat, 02 Jan 2027 00:31:05 +0000
Message-ID: <553364.rc5119741208@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580378637@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580378637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5119741208
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102003105.CImaed6LHdqyNAmGhj9lkNBKDzTNGujEEXlaU24JN1Y@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,459 @@ rec {
> [...]
> +      declarations = filter (x: x != unknownModule) opt.declarations;
> +      internal = opt.internal or false;
> +      visible = if isBool visible then visible else visible == "shallow";
> +      readOnly = opt.readOnly or false;
> +      type = opt.type.description or "unspecified";
> +    }
> +    // optionalAttrs (opt ? example) {
> +      example = lib.addErrorContext "while evaluating the example of option `${name}`" (

`optionToDocItem` is the shared internal format used by `optionAttrSetToDocList`, not the JSON Schema output. `optionToDoc'` strips bare `example` and emits `examples` (for JSON values) plus `x-example` (when `xExtensions = true`)

for `examples` / `default`, documented keeping them JSON-only in 5f30d6b803663b3f325efeb7385ef28025f8ee29 (taking the stricter reading of `SHOULD`/`RECOMMENDED`, with `x-defaultText`/`x-example` keeping non-JSON values and `literalExpression`/`literalMD`)
