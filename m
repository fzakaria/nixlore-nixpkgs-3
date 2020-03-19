From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos gerrit module
Date: Thu, 19 Mar 2020 17:06:46 +0000
Message-ID: <82929.rc395183959@nixpkgs.nixlore.dev>
In-Reply-To: <82929.rc394968157@nixpkgs.nixlore.dev>
References: <82929@nixpkgs.nixlore.dev> <82929.rc394968157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82929#discussion_r395183959
X-GitHub-Login: zimbatm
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

ce33e81f229d5b4d154355fb77065d12ee6b7ff4 makes the plugins immutable
