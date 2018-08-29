From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zabbix: fix initial database creation
Date: Wed, 29 Aug 2018 16:30:32 +0000
Message-ID: <45750.rc213748437@nixpkgs.nixlore.dev>
In-Reply-To: <45750.patch.e842ad0168cb@nixpkgs.nixlore.dev>
References: <45750@nixpkgs.nixlore.dev> <45750.patch.e842ad0168cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45750#discussion_r213748437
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
> +                ${pkgs.sudo}/bin/sudo -u ${config.services.postgresql.superUser} ${pkgs.postgresql}/bin/createuser --no-superuser --no-createdb --no-createrole zabbix || true

`su` is a bit more lightweight then `sudo`:

```
${pkgs.su}/bin/su -l ${config.services.postgresql.superUser}
```
