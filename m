From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Introduce lazyAttrsOf
Date: Fri, 22 Nov 2019 21:17:17 +0000
Message-ID: <70138.rc349797757@nixpkgs.nixlore.dev>
In-Reply-To: <70138.patch.9e97e6484722@nixpkgs.nixlore.dev>
References: <70138@nixpkgs.nixlore.dev> <70138.patch.9e97e6484722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70138#discussion_r349797757
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -366,11 +372,14 @@ rec {
> [...]
> +    # Type-check the remaining definitions, and merge them. Or throw if no definitions.
> +    mergedValue =
> +      if isDefined
> +      then foldl' (res: def:
> +        if type.check def.value then res
> +        else throw "The option value `${showOption loc}' in `${def.file}' is not of type `${type.description}'.")
> +        (type.merge loc defsFinal) defsFinal
> +      else throw "The option `${showOption loc}' is used but not defined.";

This could ask `type` for a placeholder value; something like

```suggestion
      else t.placeholder or (throw "The option `${showOption loc}' is used but not defined.");
```

`nullOr` can then have `{ placeholder = null; }`.

Not too complicated I think, while giving anyone the opportunity to add placeholders as appropriate for their use cases.
