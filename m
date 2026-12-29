From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Tue, 29 Dec 2026 02:29:21 +0000
Message-ID: <553364.rc5081178740@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580645815@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580645815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5081178740
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229022921.124Rh6azyYFJAi8EcmQOA5ppQD49Sh_-QHRYNRKJLsI@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +    ];
> +    assert isBool xExtensions;
> +    options:
> +    let
> +      ext = name: if xExtensions then "x-${name}" else name;
> +      nonStandardKeys = [
> +        "type"
> +        "default"

yeah `x-defaultText` and `x-example` keep the raw `{ _type = "literalExpression" | "literalMD"; text = ...; }` attrset from `renderOptionValue` verbatim, so downstream consumers can tell them apart and e.g. render markdown in a form or skip it in an IDE autocomplete while still getting plain json values from `default` / `examples`
