From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/types: add signed/unsigned integer types
Date: Thu, 02 Nov 2017 01:11:25 +0000
Message-ID: <27965.rc148423606@nixpkgs.nixlore.dev>
In-Reply-To: <27965.patch.aa6bb1373eb0@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev> <27965.patch.aa6bb1373eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965#discussion_r148423606
X-GitHub-Login: nbp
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

From what I understand we are moving away from asymmetrical quoting?
This set of commit changes the quoting within comments as well, please revert to do only one type of quotation mark.
