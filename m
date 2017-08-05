From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/types: add signed/unsigned integer types
Date: Sat, 05 Aug 2017 19:02:29 +0000
Message-ID: <27965.rc131527714@nixpkgs.nixlore.dev>
In-Reply-To: <27965.patch.467f6cb4705e@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev> <27965.patch.467f6cb4705e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965#discussion_r131527714
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -107,22 +107,83 @@ rec {
> [...]
> +        # the biggest int the nix lexer accepts is 9223372036854775808
> +        # the smallest int the nix lexer accepts is -9223372036854775807
> +        # unsigned64 = unsign 64 18446744073709551616;
> +
> +        signed = int;
> +        signed8 = sign 8 256;
> +        signed16 = sign 16 65536;
> +        signed32 = sign 32 4294967296;

I deliberately decided against int/uint, because

* `ints.int8` is redundant
* `ints.signed8` is more specific
* more importantly, it would lead to `uint`, which is just a bad abbreviation
