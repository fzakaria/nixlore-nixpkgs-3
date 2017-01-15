From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying interface for default gateway
Date: Sun, 15 Jan 2017 19:22:52 +0000
Message-ID: <21875.rc96145460@nixpkgs.nixlore.dev>
In-Reply-To: <21875.patch.5cbcd3af69d8@nixpkgs.nixlore.dev>
References: <21875@nixpkgs.nixlore.dev> <21875.patch.5cbcd3af69d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875#discussion_r96145460
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -352,6 +352,25 @@ rec {
> [...]
>  
> +    coercedTo = coercedType: coerceFunc: finalType: mkOptionType rec {
> +      name = "coercedTo";
> +      description = "${finalType.description} or ${coercedType.description} coerced to it";
> +      check = x: coercedType.check x || finalType.check x;
> +      merge = loc: defs:
> +        let
> +          coerceVal = val: if coercedType.check val

This code will always attempt to coerce.  If there is an overlap between the types, I am not sure this would be the expected behavior. Checking for `finalType.check` before `coercedType.check` would make more sense to prevent coercing data which already have the final type.
