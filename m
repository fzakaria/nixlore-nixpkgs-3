From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 20:15:13 +0000
Message-ID: <553364.rc4590979083@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585378983@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585378983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4590979083
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116201513.8R76uPGiJ-AyG4J2acBCTw3fPB53VCafPRRICe0IjZs@z>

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

Fixed in b135db11c181e14f7c663ace15b6cfb584857bf5
