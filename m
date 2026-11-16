From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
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
Message-ID: <20261116201513.8owqf5oDJGM5xNvl16JpCpxM43-n6f5G0TQJ4IBJmtk@z>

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

Fixed in b8604bf5f45cb0e19e9fa8723130b6897cd1156a
