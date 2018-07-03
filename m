From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators.toPlist: add floats
Date: Tue, 03 Jul 2018 20:40:55 +0000
Message-ID: <42938.rc199943836@nixpkgs.nixlore.dev>
In-Reply-To: <42938.patch.dc72e8ac0614@nixpkgs.nixlore.dev>
References: <42938@nixpkgs.nixlore.dev> <42938.patch.dc72e8ac0614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42938#discussion_r199943836
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -177,13 +177,14 @@ rec {
> [...]
> +      if isBool x   then bool ind x else
> +      if isInt x    then int ind x else
>        if isString x then str ind x else
> -      if isList x then list ind x else
> -      if isAttrs x then attrs ind x else
> +      if isList x   then list ind x else
> +      if isAttrs x  then attrs ind x else
> +      if isFloat x  then float ind x else

`builtins.isFloat` was not available in 1.11 and we should keep nixpkgs compatible until 18.09. But we can add a fallback as long as nothing in nixpkgs itself uses floats.

eg.

```nix
let
  toFloat = builtins.toFloat or (_: false);
  ...
```
