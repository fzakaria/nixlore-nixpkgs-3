From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 22:09:36 +0000
Message-ID: <553364.rc4592301466@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580602663@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580602663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4592301466
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116220936.iV4cNEAK_MUfrXj55OENCj3c4adELjHs9No3cyb9tiM@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +      properties = {
> +        boot = {
> +          type = "object";
> +          properties = {
> +            enable = {
> +              default = false;
> +              description = "Enable boot";
> +              readOnly = false;

yeah fair point, nix's `readOnly` just means it can only be set once, so a user can still set it if nothing else defines it, whereas json schema `readOnly` tells consumers/forms not to let the user edit it at all

would making it `x-readOnly` instead make more sense here?
