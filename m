From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zabbix: adding zabbix proxy support
Date: Sat, 15 Jun 2019 00:48:18 +0000
Message-ID: <63130.rc294028226@nixpkgs.nixlore.dev>
In-Reply-To: <63130.patch.155c11eb1cc2@nixpkgs.nixlore.dev>
References: <63130@nixpkgs.nixlore.dev> <63130.patch.155c11eb1cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63130#discussion_r294028226
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/zabbix-proxy.nix b/nixos/modules/services/monitoring/zabbix-proxy.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +        wantedBy = [ "multi-user.target" ];
> +        after = optional useLocalPostgres "postgresql.service";
> +
> +        preStart =
> +          ''
> +            mkdir -m 0755 -p ${stateDir} ${logDir} ${libDir}
> +            chown zabbix ${stateDir} ${logDir} ${libDir}

Please use systemd `StateDirectory`, `RuntimeDirectory`, and `LogsDirectory` instead.
