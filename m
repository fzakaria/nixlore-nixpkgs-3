From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Sun, 10 Mar 2019 22:10:22 +0000
Message-ID: <56265.rc264061609@nixpkgs.nixlore.dev>
In-Reply-To: <56265.r212624941@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.r212624941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r264061609
X-GitHub-Login: orivej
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

It seems scary to manage the database (which needs permanent storage) with systemd-tmpfiles (which services temporary files). According to https://github.com/systemd/systemd/pull/10802, the right fix is to prefix the commands in `ExecStartPre` with `+` (or `!`, or `!!`?).
