From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 23:08:51 +0000
Message-ID: <553364.rc4592950380@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580378637@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580378637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4592950380
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116230851.6CZ5yAzJYxxDeISYybKKvGpiuWPk-zslTCGdQIoQwdI@z>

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

Contributed in b8604bf5f45cb0e19e9fa8723130b6897cd1156a

`optionToDocItem` preserves `example` for backwards-compat with `optionAttrSetToDocList`

In `optionToDoc'` I mirrored the behavior of `default`, so `examples = [ opt.example ]` is emitted when it's a valid JSON value while `x-example` keeps the rendered value/literal expression
