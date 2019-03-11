From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Mon, 11 Mar 2019 01:06:52 +0000
Message-ID: <56265.rc264070067@nixpkgs.nixlore.dev>
In-Reply-To: <56265.rc264061609@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.rc264061609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r264070067
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
> @@ -36,18 +36,18 @@ with lib;
>  
>      users.groups.clickhouse.gid = config.ids.gids.clickhouse;
>  
> +    systemd.tmpfiles.rules = [
> +      "d ${stateDir} - clickhouse clickhouse - -"
> +      "e ${confDir} - clickhouse clickhouse - -"
> +    ];

@orivej After reading some clickhouse [documentation](https://clickhouse.yandex/docs/en/getting_started/) and [source](https://github.com/yandex/ClickHouse/blob/master/debian/clickhouse-server.service) I've gone ahead and drafted https://github.com/NixOS/nixpkgs/pull/56265/commits/9a816f7c08976c81cca55f1489065b7958877afb.

Thoughts?
