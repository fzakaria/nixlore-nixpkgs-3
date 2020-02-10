From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Iodine: ipv6 support, updates, hardening, nixos test....
Date: Mon, 10 Feb 2020 00:55:50 +0000
Message-ID: <79120.rc376834258@nixpkgs.nixlore.dev>
In-Reply-To: <79120.rc375159648@nixpkgs.nixlore.dev>
References: <79120@nixpkgs.nixlore.dev> <79120.rc375159648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79120#discussion_r376834258
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iodine.nix b/nixos/modules/services/networking/iodine.nix
> @@ -35,45 +37,48 @@ in
> [...]
> +                  type = types.str;
> +                  default = "";
> +                  description = "Additional command line parameters";
> +                  example = "-l 192.168.1.10 -p 23";
> +                };
> +
> +                passwordFile = mkOption {
> +                  type = types.str;

See how it's done [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/continuous-integration/buildkite-agent.nix#L96)
