From: "dongcarl" <dongcarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Sat, 24 Nov 2018 02:13:46 +0000
Message-ID: <50618.rc236030092@nixpkgs.nixlore.dev>
In-Reply-To: <50618.rc235833242@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.rc235833242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r236030092
X-GitHub-Login: dongcarl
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

I'm trying to conform to https://github.com/bitcoin/bitcoin/blob/master/doc/init.md#service-user, and https://github.com/bitcoin/bitcoin/blob/a7dc03223e915d7afb30498fe5faa12b5402f7d8/contrib/init/bitcoind.service#L18
