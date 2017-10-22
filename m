From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/types: add signed/unsigned integer types
Date: Sun, 22 Oct 2017 11:24:56 +0000
Message-ID: <27965.rc146128682@nixpkgs.nixlore.dev>
In-Reply-To: <27965.patch.467f6cb4705e@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev> <27965.patch.467f6cb4705e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965#discussion_r146128682
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -107,22 +107,83 @@ rec {
> [...]
> +        signed8 = sign 8 256;
> +        signed16 = sign 16 65536;
> +        signed32 = sign 32 4294967296;
> +
> +      };
> 
> +    /* A network port number. */
> +    port = ints.unsigned16;

I like it, and can imagine more confused users for why port doesn't accept a valid value, than confused users about why their service on port 0 doesn't work.
