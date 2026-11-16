From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 11:54:16 +0000
Message-ID: <553364.rc4585378983@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4585378983
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116115416.K5zeN6ikPMdxvHVGrHX-s0Ym91xSejNmysreqW4tPMw@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +              type = "object";
> +              additionalProperties = true;
> +            }
> +          else if name == "submodule" then
> +            let
> +              ffRes =
> +                if nested ? freeformType && nested.freeformType.nestedTypes ? elemType then
> +                  typeToSchema' seen' nested.freeformType.nestedTypes.elemType { }

input `nullOr (attrsOf int)` here yields an `additionalProperties` that currently gives an `object`, while that should be an `int`
