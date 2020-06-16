From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: enable sandbox mode
Date: Tue, 16 Jun 2020 15:55:54 +0000
Message-ID: <87833.rc440962603@nixpkgs.nixlore.dev>
In-Reply-To: <87833.patch.eed170d9ab64@nixpkgs.nixlore.dev>
References: <87833@nixpkgs.nixlore.dev> <87833.patch.eed170d9ab64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87833#discussion_r440962603
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -357,21 +358,17 @@ in
> [...]
> -            touch /tmp/mysql_init
> +            touch ${cfg.dataDir}/mysql_init
>            fi
>          '' else ''
>            if ! test -e ${cfg.dataDir}/mysql; then
>              ${mysql}/bin/mysqld --defaults-file=/etc/my.cnf ${mysqldOptions} --initialize-insecure
> -            touch /tmp/mysql_init
> +            touch ${cfg.dataDir}/mysql_init

@Izorkin maybe we still can use `/tmp`... https://github.com/NixOS/rfcs/pull/59#discussion_r440911801
