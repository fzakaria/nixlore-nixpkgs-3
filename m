From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Wed, 06 Mar 2019 21:10:59 +0000
Message-ID: <56985.rc263136455@nixpkgs.nixlore.dev>
In-Reply-To: <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r263136455
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -101,4 +101,201 @@ rec {
> [...]
> +  explicitFilterSource = name: topPath: filterArgs:
> +    builtins.path {
> +      # The `-src` suffix makes it easy to distinguish source store paths
> +      # from built output store paths in the nix store.
> +      #
> +      # Requiring an explicit name prevents the basename of the directory
> +      # making it into the store path when `./.` is used, thus preventing
> +      # impure builds in situations where ./. is a directory with random

Not sure how I feel about requiring a name, it makes the function more annoying to use, and I personally don't care much about being able to identify source derivations, so I'd be fine with some constant `name = "filtered-src"`. Having to specify a name for a `src` and the derivation itself is a bit weird too.
