From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/types: add signed/unsigned integer types
Date: Sun, 06 Aug 2017 06:21:25 +0000
Message-ID: <27965.rc131535297@nixpkgs.nixlore.dev>
In-Reply-To: <27965.patch.467f6cb4705e@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev> <27965.patch.467f6cb4705e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965#discussion_r131535297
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

I don’t buy your reasoning. If one didn’t know what signed means, one shouldn’t know what unsigned means as well. If one knew what unsigned means, the step to signed should be trivial. `uint` is the worst abbreviation of all. `u8` and `i8` are maybe easy for Rust programmers, but horrible abbreviations out of low-level system programming context.
