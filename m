From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: fix mysqlReplication test
Date: Sat, 18 May 2019 14:06:17 +0000
Message-ID: <61671.rc285343523@nixpkgs.nixlore.dev>
In-Reply-To: <61671.rc285342584@nixpkgs.nixlore.dev>
References: <61671@nixpkgs.nixlore.dev> <61671.rc285342584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61671#discussion_r285343523
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -319,6 +321,7 @@ in
>                  mkdir -m 0700 -p ${cfg.dataDir}
>                  chown -R ${cfg.user} ${cfg.dataDir}
>                  ${mysql}/bin/mysql_install_db --defaults-file=/etc/my.cnf ${installOptions}
> +                ${optionalString (cfg.replication.role == "master" || cfg.replication.role == "slave") "rm ${cfg.dataDir}/mysql-bin-${toString cfg.replication.serverId}.*"}

I think that after creating the database using `mysql_install_db --defaults-file=/etc/ my.cnf`, the files `mysql-bin-*.00000*` do not contain critical data. Deleting these files should not affect server working.
When you first start mysql, the file contents `mysql-bin-*.00000*` identical. And when replicating gives an error.
