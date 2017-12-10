From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Fix splicing, again
Date: Sun, 10 Dec 2017 21:58:46 +0000
Message-ID: <32547.rc155961736@nixpkgs.nixlore.dev>
In-Reply-To: <32547.patch.6c36d3c9e0b6@nixpkgs.nixlore.dev>
References: <32547@nixpkgs.nixlore.dev> <32547.patch.6c36d3c9e0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32547#discussion_r155961736
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -37,26 +37,25 @@ let
> [...]
> +        # Get the set of outputs of a derivation. If one derivation fails to
> +        # evaluate we don't want to diverge the entire splice, so we fall back
> +        # on {}
>          tryGetOutputs = value0: let
> -          eval = builtins.tryEval value0;
> -        in getOutputs (if eval.success then eval.value else {});
> +          inherit (builtins.tryEval value0) success value;
> +        in tryGetOutputs (lib.optionalAttrs success value);

Now `tryGetOutputs` is in infinite recursion.
