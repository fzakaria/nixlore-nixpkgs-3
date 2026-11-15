From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Sun, 15 Nov 2026 23:00:51 +0000
Message-ID: <553364.rc4580636842@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b8604bf5f45c@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b8604bf5f45c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4580636842
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115230051.qTfWCFznCz_vFwgsiTh8dudOc4DvbFJiuf8_ErKZ7JY@z>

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

note that this custom field is not legible to JSON Schema, which just checks `default`, which as per their spec `SHOULD` (!= `MUST`!) validate, i.e. even output from `literalMD` is technically valid there
