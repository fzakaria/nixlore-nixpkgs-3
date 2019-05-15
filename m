From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Wed, 15 May 2019 20:55:16 +0000
Message-ID: <50618.rc284447034@nixpkgs.nixlore.dev>
In-Reply-To: <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r284447034
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -0,0 +1,194 @@
> [...]
> +        fi
> +        ln -sf '${configFile}' '${cfg.dataDir}/bitcoin.conf'
> +      '';
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +        ExecStart = "${cfg.package}/bin/bitcoind ${cmdlineOptions}";
> +        StateDirectory = "bitcoind";

`StateDirectory` should only do something for `dataDir = "/var/lib/bitcoind"`, so you should either turn this off completely and handle permissions yourself for arbitrary `dataDir` (via `systemd.tmpfiles` preferably instead of this `preStart` script), or alternatively, don't provide a `dataDir` option at all, and make it not configurable, then it makes sense to use `StateDirectory` (without setting permissions in `preStart` either).
