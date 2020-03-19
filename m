From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos gerrit module
Date: Thu, 19 Mar 2020 15:39:51 +0000
Message-ID: <82929.rc395122337@nixpkgs.nixlore.dev>
In-Reply-To: <82929.rc394968157@nixpkgs.nixlore.dev>
References: <82929@nixpkgs.nixlore.dev> <82929.rc394968157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82929#discussion_r395122337
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
> @@ -0,0 +1,209 @@
> [...]
> +        cp -v ${gerritConfig} etc/gerrit.config
> +      ''
> +      + lib.optionalString hasBuiltinPlugins ''
> +        find plugins -type f -delete
> +        for name in ${toString cfg.builtinPlugins}; do
> +          echo "Installing builtin plugin $name.jar"
> +          rm -f plugins/$name.jar
> +          gerrit cat plugins/$name.jar > plugins/$name.jar

I feel that unless we have a *user* requesting this, we should stay opinionated. I don't think burdening everyone with mutable plugins is worth the complexity.
