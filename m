From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 20:21:01 +0000
Message-ID: <553364.rc4591043678@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585559833@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585559833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4591043678
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116202101.R65k2npDS3p86N4yg4uI0X1rCLYQgqyF5EoHMW1lDwA@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> -              default =
> -                builtins.addErrorContext
> -                  "while evaluating the ${
> -                    if opt ? defaultText then "defaultText" else "default value"
> -                  } of option `${name}`"
> -                  (renderOptionValue (opt.defaultText or opt.default or opt.type.emptyValue.value));
> +              schema = (subDocs.schema or subDocs) // {
> +                additionalProperties = freeform;

Fixed in b8604bf5f45cb0e19e9fa8723130b6897cd1156a
