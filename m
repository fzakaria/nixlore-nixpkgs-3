From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Wed, 28 Oct 2026 16:45:07 +0000
Message-ID: <578640.rc4403440457@nixpkgs.nixlore.dev>
In-Reply-To: <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4403440457
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261028164507.vWp0quuZXuwYVmxrJK9wWgc7dl-Js6_xnUhfqa-DJCU@z>

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +        # If "goSum" is supplied then it can cause the vendor directory to rebuild.
> +        # Attach the hash name of the "go.sum" file so we can rebuild when it changes.
> +        suffix = lib.optionalString (
> +          goSum != null
> +        ) "-${(lib.removeSuffix "-go.sum" (lib.removePrefix "${builtins.storeDir}/" goSum))}";
> +      in
> +      "${prefix}go-modules${suffix}",

This `name` attribute value will be outdated when `pname` or `version` gets overridden with `<pkg>.overrideAttrs`.

Please reference them from `finalAttrs` instead.

The same is true for other arguments.
