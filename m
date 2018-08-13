From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: add manual config generation
Date: Mon, 13 Aug 2018 16:28:51 +0000
Message-ID: <44923.rc209674969@nixpkgs.nixlore.dev>
In-Reply-To: <44923.patch.64223a2c1b1e@nixpkgs.nixlore.dev>
References: <44923@nixpkgs.nixlore.dev> <44923.patch.64223a2c1b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44923#discussion_r209674969
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -4,27 +4,392 @@ with lib;
> [...]
> +      };
> +
> +      Influence = mkOption {
> +        type = nullOr int;
> +        default = null;
> +        description = ''
> +          Influence will be used order cooling devices. First cooling device will be
> +          used, which has highest influence.

This seems to just be an ordering of cooling devices, which can be implemented in Nix by ordering the lists how you want them and/or `mkOrder`, so doesn't need an option I think (unless I'm missing something).
