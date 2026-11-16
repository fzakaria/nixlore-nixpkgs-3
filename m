From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 20:19:05 +0000
Message-ID: <553364.rc4591022455@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580351197@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580351197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4591022455
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116201905.DpUPXRO_l_JzwcVcBRkPc0MyGVY1LBH_F53pANp5BCI@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,459 @@ rec {
> [...]
> +                type = "integer";
> +              }
> +              // optionalAttrs (all isBool vals) {
> +                type = "boolean";
> +              }
>              )
> +          else if name == "nullor" then
> +            combineAnyOf [

See 43fbf14e8f8a876d8ead72560ba970d9b8aecaad

Leaving `anyOf = [ { type = ... }, { type = ... } ]` intact for `either` is the only safe thing we can do without implementing a merge engine I think

For example say branch A is `{ type = "integer", minimum = 2 }` and branch B is `{ type = "integer", maximum = -2 }` we cannot merge those into `{ type = "integer", minimum = 2, maximum = -2 }`

branch A being `{ type = "string", pattern = "foo" }` and branch B being `{ type = "string", pattern = "bar" }` is another example
