From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Tue, 29 Dec 2026 02:29:23 +0000
Message-ID: <553364.rc5081178877@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4584605179@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4584605179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5081178877
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229022923.1DEe0D2bHuHnxRZl0kN_FWE_-kG8_9o0ijLfkOjfSgg@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +          properties = {
> +            enable = {
> +              default = false;
> +              description = "Enable boot";
> +              readOnly = false;
> +              type = "boolean";
> +              x-declarations = [ ];
> +              x-defaultText = { _type = "literalExpression"; text = "false"; };

yeah that's what it does now - `isJsonValue` filters out attrsets with `_type` so `{ _type = "literalExpression"; ... }` never ends up in `default`, it only goes in `x-defaultText`
