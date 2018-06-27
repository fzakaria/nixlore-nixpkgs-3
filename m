From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Upstream PLIST handling
Date: Wed, 27 Jun 2018 20:13:19 +0000
Message-ID: <42669.rc198625921@nixpkgs.nixlore.dev>
In-Reply-To: <42669.patch.337b58950b9f@nixpkgs.nixlore.dev>
References: <42669@nixpkgs.nixlore.dev> <42669.patch.337b58950b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42669#discussion_r198625921
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -175,4 +175,52 @@ rec {
> [...]
> +    if isBool x then pprBool ind x else
> +    if isInt x then pprInt ind x else
> +    if isString x then pprStr ind x else
> +    if isList x then pprList ind x else
> +    if isAttrs x then pprAttrs ind x else
> +    throw "invalid plist type";
> +
> +  pprLiteral = ind: x: ind + x;

I wouldn't expose these. None of those helper functions are useful except for maybe a version of `toPLIST` without the header, but it should probably have a better name in that case.
