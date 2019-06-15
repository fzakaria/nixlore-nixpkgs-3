From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zabbix: adding zabbix proxy support
Date: Sat, 15 Jun 2019 01:07:55 +0000
Message-ID: <63130.rc294029145@nixpkgs.nixlore.dev>
In-Reply-To: <63130.patch.155c11eb1cc2@nixpkgs.nixlore.dev>
References: <63130@nixpkgs.nixlore.dev> <63130.patch.155c11eb1cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63130#discussion_r294029145
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/zabbix-proxy.nix b/nixos/modules/services/monitoring/zabbix-proxy.nix
> @@ -0,0 +1,133 @@
> [...]
> +                cat ${pkgs.zabbix.server}/share/zabbix/db/schema/postgresql.sql | ${pkgs.su}/bin/su -s "$SHELL" zabbix -c '${pkgs.postgresql}/bin/psql zabbix'
> +                touch "${libDir}/db-created"
> +            fi
> +          '';
> +
> +        path = [ pkgs.nettools ];
> +
> +        serviceConfig.ExecStart = "@${pkgs.zabbix.proxy}/sbin/zabbix_proxy zabbix_proxy --config ${configFile}";

Style nitpick but it is preferred to avoid extra typing like so:
```
serviceConfig = {
  ExecStart = "@${pkgs.zabbix.proxy}/sbin/zabbix_proxy zabbix_proxy --config ${configFile}";
  Type = "forking";
  ...
};
```
