From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/types: add signed/unsigned integer types
Date: Fri, 03 Nov 2017 11:01:30 +0000
Message-ID: <27965.rc148754510@nixpkgs.nixlore.dev>
In-Reply-To: <27965.rc148423606@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev> <27965.rc148423606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965#discussion_r148754510
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -338,7 +338,7 @@ rec {
>      # Type-check the remaining definitions, and merge them.
>      mergedValue = foldl' (res: def:
>        if type.check def.value then res
> -      else throw "The option value `${showOption loc}' in `${def.file}' is not a ${type.description}.")
> +      else throw "The option value `${showOption loc}' in `${def.file}' is not of type `${type.description}'.")

We are? My impression was Eelco would like to keep the “special” quoting?
