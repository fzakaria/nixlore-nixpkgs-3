From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: Refactor meta checks
Date: Wed, 05 Jul 2017 13:50:40 +0000
Message-ID: <27045.rc125647896@nixpkgs.nixlore.dev>
In-Reply-To: <27045.rc125191842@nixpkgs.nixlore.dev>
References: <27045@nixpkgs.nixlore.dev> <27045.rc125191842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27045#discussion_r125647896
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/check-meta.nix b/lib/check-meta.nix
> @@ -0,0 +1,200 @@
> [...]
> +        if metaTypes.${k}.check v then null else "key '${k}' has a value ${v} of an invalid type ${builtins.typeOf v}; expected ${metaTypes.${k}.description}"
> +      else "key '${k}' is unrecognized; expected one of: \n\t      [${lib.concatMapStringsSep ", " (x: "'${x}'") (lib.attrNames metaTypes)}]";
> +    checkMeta = meta: if shouldCheckMeta then lib.remove null (lib.mapAttrsToList checkMetaAttr meta) else [];
> +
> +    # Check if a derivation is valid, that is whether it passes checks for
> +    # e.g brokenness or license.
> +    #
> +    # Return { valid: Bool } and additionally

It's more of a:

```haskell
data  Result = Valid | Invalid { reason :: String, ErrorMsg :: String }
```

Where `valid: Bool` is the tag in the tagged union, and thus must always be present.
