From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sun, 21 Apr 2019 12:59:44 +0000
Message-ID: <55422.rc277167302@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc277140751@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc277140751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r277167302
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +      script = ''
> +        ${pkgs.ethminer}/bin/.ethminer-wrapped \
> +          --farm-recheck ${toString cfg.recheckInterval} \
> +          --report-hashrate \
> +          --${cfg.toolkit} \
> +          --api-port ${toString cfg.apiPort} \
> +          --pool stratum1+tcp://${cfg.wallet}@${lib.escapeShellArg cfg.pool}:${toString cfg.stratumPort}/${lib.escapeShellArg cfg.rig}/${lib.escapeShellArg cfg.registerMail}

added `poolUrl` variable for this.
