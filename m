From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Sun, 10 Mar 2019 23:46:11 +0000
Message-ID: <56265.rc264065847@nixpkgs.nixlore.dev>
In-Reply-To: <56265.rc264061609@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.rc264061609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r264065847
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

The reason so many of these commits use tmpfiles.d is that the modules don't hardcode state and conf directories, but instead let the user specify them. Using StateDirectory, RuntimeDirectory, etc... should be preferred to tmpfiles.d when possible.

Now that I actually take a look at the code again I see that the author of that module *did* hardcode the path to live under /var/lib and /etc which is great! That means this commit *should* be fixed... but to use [StateDirectory and ConfigurationDirectory](https://www.freedesktop.org/software/systemd/man/systemd.exec.html) instead of tmpfiles.d, not mkdir though.

Keep in mind if stateDir and confDir were configurable tmpfiles.d still would be the correct way.

I'll go ahead and fix that...
