From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zabbix: adding zabbix proxy support
Date: Sat, 15 Jun 2019 10:28:45 +0000
Message-ID: <63130.rc294042557@nixpkgs.nixlore.dev>
In-Reply-To: <63130.rc294028375@nixpkgs.nixlore.dev>
References: <63130@nixpkgs.nixlore.dev> <63130.rc294028375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63130#discussion_r294042557
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/zabbix-proxy.nix b/nixos/modules/services/monitoring/zabbix-proxy.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +    users.users = singleton
> +      { name = "zabbix";
> +        uid = config.ids.uids.zabbix;
> +        description = "Zabbix daemon user";
> +      };
> +
> +    systemd.services."zabbix-proxy" =

Does this service require running as `root`? Or is it the `postgresql` stuff that requires `root`/`sudo`?
