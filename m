From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Tue, 29 Dec 2026 02:29:24 +0000
Message-ID: <553364.rc5081179007@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4584625027@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4584625027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5081179007
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229022924.6y7nbQLbryg6T9m-9YfInR5WdPv_KNRF3pox95lte5Y@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +        }
> +      else
> +        base;
> +
> +  typeToSchema = typeToSchema' [ ];
> +
> +  /**
> +    Generate documentation template as a JSON Schema compatible attribute set preserving module option structure.

yeah same as https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4591652776 - `lib/tests` has to stay pure nix without node/python deps, so running `ajv` or `check-jsonschema` against the output would belong in `pkgs/test/` (fwiw i ran `check-jsonschema --check-metaschema` against the output locally and it passes)
