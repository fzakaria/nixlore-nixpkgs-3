From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Sat, 24 Nov 2018 10:04:24 +0000
Message-ID: <50618.rc236037773@nixpkgs.nixlore.dev>
In-Reply-To: <50618.rc235833242@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.rc235833242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r236037773
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -0,0 +1,196 @@
> [...]
> +        type = types.path;
> +        default = "/var/lib/bitcoind";
> +        description = "The data directory for bitcoind.";
> +      };
> +
> +      user = mkOption {
> +        type = types.str;
> +        default = "bitcoin";

Make sense to do what upstream does.
