From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.options: add `optionToDoc`
Date: Sat, 02 Jan 2027 00:31:07 +0000
Message-ID: <553364.rc5119741271@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580636842@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580636842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5119741271
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102003107.V0kP6ct72P9rU2bGuGzaU1Iy4hRPlmSu0D338Gc-z40@z>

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

documented keeping `default`/`examples` JSON-only in 5f30d6b803663b3f325efeb7385ef28025f8ee29 (holding off on a toggle until a downstream consumer needs Nix attrsets inside `default`/`examples`, since `x-defaultText`/`x-example` already keep them)
