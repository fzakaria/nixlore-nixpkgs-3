From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Module system improvements
Date: Wed, 14 Sep 2022 12:46:42 +0000
Message-ID: <6794.rc970761461@nixpkgs.nixlore.dev>
In-Reply-To: <6794.rc970695455@nixpkgs.nixlore.dev>
References: <6794@nixpkgs.nixlore.dev> <6794.rc970695455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6794#discussion_r970761461
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -109,24 +110,30 @@ rec {
>  
>      listOf = elemType: mkOptionType {
>        name = "list of ${elemType.name}s";
> -      check = value: isList value && all elemType.check value;
> +      check = isList;

Thanks for the input. How about type checking the `meta` attribute as an entire module system like in NixOS, instead of doing things manually?

```nix
      attrs = (lib.evalModules {
        modules = [ {
          options = metaTypes;
          config = meta;
        } ];
      }).config;
```

This allows us to leverage all of the existing infrastructure, and the only thing that needs to change for that is to modify `metaTypes` to become a "module" instead of just a type declaration.

(Alternatively, how would `checkType` look like? How do I even use `mergeDefinitions`?)
