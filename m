From: "jonasnick" <jonasnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Fri, 23 Nov 2018 01:04:16 +0000
Message-ID: <50618.rc235833841@nixpkgs.nixlore.dev>
In-Reply-To: <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r235833841
X-GitHub-Login: jonasnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -0,0 +1,196 @@
> [...]
> +      description = "Bitcoin daemon";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        if ! test -e ${cfg.dataDir}; then
> +          mkdir -m 0770 -p '${cfg.dataDir}'
> +          chown '${cfg.user}:${cfg.group}' '${cfg.dataDir}'
> +          ln -s '${configFile}' '${cfg.dataDir}/bitcoin.conf'

I don't think this works because it only uploads the symlink when the datadir does not exist yet. `ln -sf` should be outside of the if body.
