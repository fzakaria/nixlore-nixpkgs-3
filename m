From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Thu, 19 Mar 2020 11:38:38 +0000
Message-ID: <82743.rc394963888@nixpkgs.nixlore.dev>
In-Reply-To: <82743.rc394901944@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev> <82743.rc394901944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#discussion_r394963888
X-GitHub-Login: infinisil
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

I had it this way initially, without `prefix`, and generating error messages for invalid options by converting `some.invalid.option = ...` to `loc = [ "some" "invalid" "option" ]`. But that doesn't work well with `some.invalid.option = mkDefault ...`, because `loc` would then be e.g. `[ ... "_type" ]`, because `mkDefault` returns an attrset as well, and there's no way for it to know not to recurse into it. I can imagine other cases where something like this happens. So keeping track of the `prefix` doesn't make this a problem.

Also the prefix would be needed to throw a better error message in the case I mentioned above
