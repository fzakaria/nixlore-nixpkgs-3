From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Fri, 20 Sep 2019 20:12:29 +0000
Message-ID: <68604.rc326786073@nixpkgs.nixlore.dev>
In-Reply-To: <68604.patch.6b3cc03b4550@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.patch.6b3cc03b4550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r326786073
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -0,0 +1,202 @@
> [...]
> +        default = null;
> +        description = "Group id to run with.";
> +      };
> +
> +      signal = mkOption {
> +        type = types.nullOr types.int;
> +        default = null;
> +        description = "Signal to send to the command when exit it (default: 1, SIGHUP).";

What do numbers represent? Should be mentioned in the description.

And if you mention the default here, you might as well use `default = 1` with `type = types.int` (or even `types.ints.u8`). Similarly with other options.
