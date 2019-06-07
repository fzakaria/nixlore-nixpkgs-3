From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riemann-tools: 0.2.13 -> 0.2.14, add more config options
Date: Fri, 07 Jun 2019 18:55:19 +0000
Message-ID: <62607.rc291715210@nixpkgs.nixlore.dev>
In-Reply-To: <62607.patch.9c07699e5b39@nixpkgs.nixlore.dev>
References: <62607@nixpkgs.nixlore.dev> <62607.patch.9c07699e5b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62607#discussion_r291715210
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/riemann-tools.nix b/nixos/modules/services/monitoring/riemann-tools.nix
> @@ -34,8 +37,24 @@ in {
> [...]
> +        type = types.listOf types.string;
> +        default = [];
> +        description = ''
> +          A list of attributes and their values (name=value) added to the events.
> +        '';
> +        example = ["myattribute=42"];
> +      };
> +      commandSwitches = mkOption {

There's some precedence for calling this `extraArgs`, so I think we should stick with that.
