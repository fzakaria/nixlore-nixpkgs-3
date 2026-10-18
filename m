From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Sun, 18 Oct 2026 13:39:30 +0000
Message-ID: <519313.rc4307236814@nixpkgs.nixlore.dev>
In-Reply-To: <519313.patch.c56552766e58@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.patch.c56552766e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r4307236814
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018133930.81MqdEJNyC4HL1eXroi2MPz-JDh102hG4CJGkWJ9Scs@z>

> diff --git a/maintainers/scripts/nvidia-source-hashes/default.nix b/maintainers/scripts/nvidia-source-hashes/default.nix
> @@ -0,0 +1,286 @@
> [...]
> +  # contributes its `passthru` one level deep, and `tryEval` drops what fails.
> +  sourcesIn =
> +    system: namespace:
> +    let
> +      walk =
> +        inPassthru: path: value:
> +        let
> +          step = builtins.tryEval (

It would make sense to use builtins.deepSeq here to force the traversal result before checking step.success. Since tryEval only evaluates to WHNF, errors in lazy list elements could otherwise escape the handler.
