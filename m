From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Module system improvements
Date: Wed, 14 Sep 2022 12:10:02 +0000
Message-ID: <6794.rc970722807@nixpkgs.nixlore.dev>
In-Reply-To: <6794.rc970695455@nixpkgs.nixlore.dev>
References: <6794@nixpkgs.nixlore.dev> <6794.rc970695455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6794#discussion_r970722807
X-GitHub-Login: ncfavier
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

I think one reason might be that, with this change, we get more localised errors, for example
```
A definition for option `foo.[definition 1-entry 2]' is not of type `bar'.
```
instead of
```
A definition for option `foo' is not of type `list of bar'.
```
and similarly for `attrsOf`. I think we want to keep this behaviour.

We should also be careful not to duplicate work, as type checking is currently done by `mergeDefinitions`.
