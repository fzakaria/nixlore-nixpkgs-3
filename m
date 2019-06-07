From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riemann-tools: 0.2.13 -> 0.2.14, add more config options
Date: Fri, 07 Jun 2019 18:56:23 +0000
Message-ID: <62607.rc291715550@nixpkgs.nixlore.dev>
In-Reply-To: <62607.patch.9c07699e5b39@nixpkgs.nixlore.dev>
References: <62607@nixpkgs.nixlore.dev> <62607.patch.9c07699e5b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62607#discussion_r291715550
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/riemann-tools.nix b/nixos/modules/services/monitoring/riemann-tools.nix
> @@ -34,8 +37,24 @@ in {
>            Address of the host riemann node. Defaults to localhost.
>          '';
>        };
> +      attributes = mkOption {

I feel like this doesn't add a lot of value over `commandSwitches` (which I would prefer be called `extraArgs`) -- can we scrap it? Keeping NixOS modules small and simple is good for evaluation time and maintainability :)
