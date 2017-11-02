From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] NixOS/zabbix-{server,agent}: 1.8 -> 3.4 wip
Date: Thu, 02 Nov 2017 10:28:28 +0000
Message-ID: <31123.rc148492407@nixpkgs.nixlore.dev>
In-Reply-To: <31123.patch.10729b47b246@nixpkgs.nixlore.dev>
References: <31123@nixpkgs.nixlore.dev> <31123.patch.10729b47b246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31123#discussion_r148492407
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/zabbix-server.nix b/nixos/modules/services/monitoring/zabbix-server.nix
> @@ -103,8 +103,8 @@ in
>              chown zabbix ${stateDir} ${logDir} ${libDir}
>  
>              if ! test -e "${libDir}/db-created"; then
> -                ${pkgs.postgresql}/bin/createuser --no-superuser --no-createdb --no-createrole zabbix || true
> -                ${pkgs.postgresql}/bin/createdb --owner zabbix zabbix || true
> +                ${pkgs.sudo}/bin/sudo -u postgres ${pkgs.postgresql}/bin/createuser --no-superuser --no-createdb --no-createrole zabbix || true
> +                ${pkgs.sudo}/bin/sudo -u postgres ${pkgs.postgresql}/bin/createdb --owner zabbix zabbix || true

Maybe using `runuser` from utillinux is the better approach here or using `su` as below.
