From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zabbix: adding zabbix proxy support
Date: Sat, 15 Jun 2019 11:33:14 +0000
Message-ID: <63130.rc294044192@nixpkgs.nixlore.dev>
In-Reply-To: <63130.rc294028375@nixpkgs.nixlore.dev>
References: <63130@nixpkgs.nixlore.dev> <63130.rc294028375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63130#discussion_r294044192
X-GitHub-Login: mmahut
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

I need sudo to `postgresql` user in order to create the database and its associated user.
