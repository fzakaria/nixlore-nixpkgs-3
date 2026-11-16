From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 21:29:38 +0000
Message-ID: <553364.rc4591850719@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585776220@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585776220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4591850719
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116212938.JTpPAkjEBawpvTBsj2j07ua5nKCfiPVeQqgHSZXeZEA@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +          type = "object";
> +          properties = {
> +            enable = {
> +              default = false;
> +              description = "Enable boot";
> +              readOnly = false;
> +              type = "boolean";
> +              x-declarations = [ ];

the nix-specific fields (`x-declarations`, `x-nixType`, etc.) are there mainly for parity with `optionAttrSetToDocList` - e.g. doc generators, search tools, or IDEs wanting jump-to-definition (`x-declarations`) and the original nix type string (`x-nixType`)

fair point on bloat and locking in raw metadata though. right now `xExtensions` only toggles the `x-` prefix (for openapi compat), maybe we should have an option to omit nix-specific annotations completely (or omit them by default) and document each one?
