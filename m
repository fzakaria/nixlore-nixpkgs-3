From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/types: add signed/unsigned integer types
Date: Fri, 03 Nov 2017 11:16:51 +0000
Message-ID: <27965.rc148757273@nixpkgs.nixlore.dev>
In-Reply-To: <27965.rc148424530@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev> <27965.rc148424530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965#discussion_r148757273
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -107,22 +107,80 @@ rec {
> [...]
>        check = isString;
>        merge = mergeOneOption;
>      };
> 
> -    # Merge multiple definitions by concatenating them (with the given
> -    # separator between the values).
> +    /* Merge multiple definitions by concatenating them (with the given
> +       separator between the values). */

I’d like to make `/**/` default for “docstrings”, so that they can be distinguished from in-line comments easily.
