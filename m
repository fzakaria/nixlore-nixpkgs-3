From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 20:13:35 +0000
Message-ID: <553364.rc4590960990@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585538903@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585538903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4590960990
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116201335.cn5iriJrjLb5-w5EcLN7d9961PIl6egE6yr4-eMjQik@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +          in
> +          {
> +            schema = {
> +              type = "object";
> +              inherit properties;
> +            }
> +            // optionalAttrs (req != [ ]) {
> +              required = req;

Fixed in e60762f891124bb46c01e5565334a9b80af5702c
