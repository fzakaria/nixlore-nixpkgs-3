From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Thu, 21 Mar 2019 12:02:13 +0000
Message-ID: <56265.rc267725251@nixpkgs.nixlore.dev>
In-Reply-To: <56265.rc264061609@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.rc264061609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r267725251
X-GitHub-Login: zimbatm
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

Can the StateDirectory take an arbitrary absolute path as well?
