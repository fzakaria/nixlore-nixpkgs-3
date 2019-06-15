From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zabbix: adding zabbix proxy support
Date: Sat, 15 Jun 2019 09:59:56 +0000
Message-ID: <63130.rc294041752@nixpkgs.nixlore.dev>
In-Reply-To: <63130.rc294027949@nixpkgs.nixlore.dev>
References: <63130@nixpkgs.nixlore.dev> <63130.rc294027949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63130#discussion_r294041752
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/zabbix-proxy.nix b/nixos/modules/services/monitoring/zabbix-proxy.nix
> @@ -0,0 +1,133 @@
> [...]
> +      type = types.str;
> +      description = ''
> +        Hostname or IP address of the database server.
> +        Use an empty string ("") to use peer authentication.
> +      '';
> +    };
> +
> +    services.zabbixProxy.dbPassword = mkOption {

What is the best way to paste the content of the file into `zabbix_proxy.conf` which is writen using `configFile`? I haven't find anything useful.
