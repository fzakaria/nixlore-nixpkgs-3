From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: fix service so it works with mysql80 package [20.03 backport]
Date: Tue, 24 Mar 2020 01:14:57 +0000
Message-ID: <83254.rc396850275@nixpkgs.nixlore.dev>
In-Reply-To: <83254.rc396848429@nixpkgs.nixlore.dev>
References: <83254@nixpkgs.nixlore.dev> <83254.rc396848429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83254#discussion_r396850275
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -307,9 +299,14 @@ in
> [...]
> +            touch /tmp/mysql_init
> +          fi
> +        '' else ''
>            if ! test -e ${cfg.dataDir}/mysql; then
> -            ${mysql}/bin/mysql_install_db --defaults-file=/etc/my.cnf ${installOptions}
> +            ${mysql}/bin/mysqld --defaults-file=/etc/my.cnf ${mysqldOptions} --initialize-insecure
>              touch /tmp/mysql_init
>            fi

> As time goes by mariadb and mysql drift further apart so I figured in this case maybe just keep it separate in case there is more divergence...

That is a good point, this is probably fine if the actual conditional changes.
