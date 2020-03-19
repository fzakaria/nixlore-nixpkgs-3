From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos gerrit module
Date: Thu, 19 Mar 2020 12:53:55 +0000
Message-ID: <82929.rc395002915@nixpkgs.nixlore.dev>
In-Reply-To: <82929.rc394993896@nixpkgs.nixlore.dev>
References: <82929@nixpkgs.nixlore.dev> <82929.rc394993896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82929#discussion_r395002915
X-GitHub-Login: zimbatm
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

I think we will need a manual entry for operations.

In that use-case, I have the `its-jira` plugin and wanted to discover the options. The easiest way to do that is to run `gerrit init` on an existing instance, go through the CLI answers. Then look at the mutated `gerrit.config` and record the changes back into the nixos config for the next deployment.
