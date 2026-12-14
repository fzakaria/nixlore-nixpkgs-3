From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Mon, 14 Dec 2026 10:32:42 +0000
Message-ID: <578640.rc4911583693@nixpkgs.nixlore.dev>
In-Reply-To: <578640.patch.bfd532044cd5@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.patch.bfd532044cd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4911583693
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214103242.V8L0jI-eh7OfQFEiiQGELNF1XsOz6NP2MWmJF50kdho@z>

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +          # If "goSum" is supplied then it can cause the vendor directory to rebuild.
> +          # Attach the hash name of the "go.sum" file so we can rebuild when it changes.
> +          suffix = lib.optionalString (
> +            goSum != null
> +          ) "-${(lib.removeSuffix "-go.sum" (lib.removePrefix "${builtins.storeDir}/" finalAttrs.goSum))}";
> +        in
> +        "${prefix}go-modules${suffix}",

Another hot path optimisation.

```suggestion
      name ?
        let
          inherit (finalAttrs)
            pname
            version
            goSum
            ;
        in
        if pname == null || version == null then
          throw "fetchGoModules requires either a `name`, or both `pname` and `version`"
        else if goSum == null then
          "${pname}-${version}-go-modules"
        else
          # If "goSum" is supplied then it can cause the vendor directory to rebuild.
          # Attach the hash name of the "go.sum" file so we can rebuild when it changes.
          "${pname}-${version}-go-modules-${(lib.removeSuffix "-go.sum" (lib.removePrefix "${builtins.storeDir}/" goSum))}",
```
