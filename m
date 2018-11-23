From: "jonasnick" <jonasnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Fri, 23 Nov 2018 00:45:34 +0000
Message-ID: <50618.rc235832988@nixpkgs.nixlore.dev>
In-Reply-To: <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r235832988
X-GitHub-Login: jonasnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -0,0 +1,196 @@
> [...]
> +        if ! test -e ${cfg.dataDir}; then
> +          mkdir -m 0770 -p '${cfg.dataDir}'
> +          chown '${cfg.user}:${cfg.group}' '${cfg.dataDir}'
> +          ln -s '${configFile}' '${cfg.dataDir}/bitcoin.conf'
> +        fi
> +      '';
> +      serviceConfig = {
> +        Type = "forking";

It is better to not use `-daemon` and `"forking"` because then logs will show up in the journal
