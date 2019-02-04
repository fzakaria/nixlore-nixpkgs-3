From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/grafana:_add_provisioning_of_pre-configur?= =?utf-8?q?ed_Grafana_with_dashb=E2=80=A6?=
Date: Mon, 04 Feb 2019 21:35:56 +0000
Message-ID: <54561.rc253655500@nixpkgs.nixlore.dev>
In-Reply-To: <54561.patch.b3ae33c38445@nixpkgs.nixlore.dev>
References: <54561@nixpkgs.nixlore.dev> <54561.patch.b3ae33c38445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54561#discussion_r253655500
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -366,10 +430,15 @@ in {
>          User = "grafana";
>        };
>        preStart = ''
> +        mkdir -p ${cfg.dataDir}/provisioning/{dashboards,datasources}
> +        cat ${datasourceConfig} > ${cfg.dataDir}/provisioning/datasources/datasource_conf.yml
> +        cat ${dashboardConfig} > ${cfg.dataDir}/provisioning/dashboards/dashboard_conf.yml
> +        cat ${dashboardFile} > ${cfg.dataDir}/provisioning/dashboards/dashboard.json

Useless use of cat, you can just `ln -s` these. Also, doesn't this break backwards compatibility for people that had these files specified already?
