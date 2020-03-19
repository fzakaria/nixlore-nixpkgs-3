From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Thu, 19 Mar 2020 09:46:05 +0000
Message-ID: <82743.rc394901944@nixpkgs.nixlore.dev>
In-Reply-To: <82743.patch.42cf8130d76a@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev> <82743.patch.42cf8130d76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#discussion_r394901944
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -291,19 +333,41 @@ rec {
> [...]
> +        // removeAttrs defnsByName' (attrNames matchedOptions);
> +    in {
> +      inherit matchedOptions;
> +
> +      # Transforms unmatchedDefnsByName into a list of definitions
> +      unmatchedDefns = concatLists (mapAttrsToList (name: defs:
> +        map (def: def // {
> +          # Set this so we know when the definition first left unmatched territory

You could already modify the `value` as you go.

```
value = { ${name} = def.value; };
```

This removes the need to `map` right before `structuredConfig._module.unstructuredType.merge`. You'd just maintain a consistent `def` all the time.

It may also remove the need for `def.prefix`, depending on whether we need it for error messages.
