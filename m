From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Tue, 29 Dec 2026 02:29:26 +0000
Message-ID: <553364.rc5081179138@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4584903008@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4584903008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5081179138
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229022926.gqTqY5DJ0iUmB_2Glv79dHNoh9pYpJLK0wWVzxBeRms@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +              };
> +            }
> +          else if name == "attrs" then
> +            mkLeaf {
> +              type = "object";
> +              additionalProperties = true;
> +            }
> +          else if name == "submodule" then

if you mean plain nested option sets (like `options.boot.enable`), `onAttrSet` turns each intermediate attrset into `{ type = "object"; properties = ...; }`

if you mean `types.attrs` / `types.attrsOf`, those emit `{ type = "object"; additionalProperties = ...; }` (and `types.submodule { freeformType = ...; }` maps `freeformType` to `additionalProperties`)
