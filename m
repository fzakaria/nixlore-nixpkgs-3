From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cadvisor: expose interval options
Date: Mon, 27 May 2019 16:23:03 +0000
Message-ID: <62071.rc287841602@nixpkgs.nixlore.dev>
In-Reply-To: <62071.patch.a0aa010068b9@nixpkgs.nixlore.dev>
References: <62071@nixpkgs.nixlore.dev> <62071.patch.a0aa010068b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62071#discussion_r287841602
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cadvisor.nix b/nixos/modules/services/monitoring/cadvisor.nix
> @@ -84,6 +84,27 @@ in {
> [...]
>          description = "Cadvisor storage driver, enable secure communication.";
>        };
> +
> +      globalHousekeepingInterval = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = "Interval between global housekeepings";
> +        example = "1m0s";

Can you put the format for this in the description?
