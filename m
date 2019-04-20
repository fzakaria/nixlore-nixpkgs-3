From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sat, 20 Apr 2019 20:00:01 +0000
Message-ID: <55422.rc277144875@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc277140675@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc277140675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r277144875
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -0,0 +1,114 @@
> [...]
> +        type = types.int;
> +        default = -3333;
> +        description = "Ethminer api port. minus sign puts api in read-only mode.";
> +      };
> +
> +      wallet = mkOption {
> +        type = types.str;
> +        example = "1x0484A1EfB3C88B0C7dE21919D480fF51099c8113";

Well of course you can't guarantee it, but if you generate a random number, the chance of it corresponding to a valid address is in the order of 0.0000000001% or so. We still want plausible examples though, which an address starting with `1x` is not. `0x01234...` is perfect though, it even signifies that this is an example value, and it's just as improbably to be an actual address as a random number.
