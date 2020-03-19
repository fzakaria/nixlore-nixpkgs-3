From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos gerrit module
Date: Thu, 19 Mar 2020 12:37:34 +0000
Message-ID: <82929.rc394993896@nixpkgs.nixlore.dev>
In-Reply-To: <82929.patch.d37a0dca1322@nixpkgs.nixlore.dev>
References: <82929@nixpkgs.nixlore.dev> <82929.patch.d37a0dca1322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82929#discussion_r394993896
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
> @@ -0,0 +1,209 @@
> [...]
> +
> +        # install gerrit.war for the plugin manager
> +        rm -rf bin
> +        mkdir bin
> +        ln -sf ${cfg.package}/webapps/${cfg.package.name}.war bin/gerrit.war
> +
> +        # copy the config, keep it mutable because Gerrit
> +        cp -v ${gerritConfig} etc/gerrit.config

What is mutable for if not `serverId`?
