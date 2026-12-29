From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Tue, 29 Dec 2026 02:29:20 +0000
Message-ID: <553364.rc5081178620@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580636842@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580636842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5081178620
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229022920.5pRZW4OReiz8c-zZVp8NAeKxjT9TEWkXq7-b44nFCTY@z>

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

even if the spec only says SHOULD, putting a nix `{ _type = "literalMD"; ... }` attrset into `default` breaks validators (like ajv with `useDefaults`) and forms/IDEs that expect `default` to actually match the option's `type`

so `default` only gets actual json values, and `x-defaultText` keeps the rendered nix expression / literalMD
