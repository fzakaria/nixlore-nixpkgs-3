From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sat, 20 Apr 2019 17:10:35 +0000
Message-ID: <55422.rc277140675@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.3325773754f8@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.3325773754f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r277140675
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

You still haven't changed this! This is getting annoying, I can't trust you like this if you mark everything as resolved when in fact it's still the same. Yes you changed the "0x" to "1x", but "0x" is supposed to signify that it's a hex address, "1x" is invalid for that
