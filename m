From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: Add oneOf, extension of either to a list of types
Date: Tue, 06 Aug 2019 10:22:46 +0000
Message-ID: <65728.rc310990083@nixpkgs.nixlore.dev>
In-Reply-To: <65728.patch.9a44f44d4c0d@nixpkgs.nixlore.dev>
References: <65728@nixpkgs.nixlore.dev> <65728.patch.9a44f44d4c0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65728#discussion_r310990083
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -443,6 +443,13 @@ rec {
> [...]
>      };
>  
> +    # Any of the types in the given list
> +    oneOf = ts:
> +      let
> +        head' = if ts == [] then throw "types.oneOf needs to get at least one type in its argument" else head ts;
> +        tail' = tail ts;
> +      in foldl either head' tail';

Use `foldl'` here, lazy `foldl` is basically never what you want.
