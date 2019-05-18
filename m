From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: fix mysqlReplication test
Date: Sat, 18 May 2019 13:33:06 +0000
Message-ID: <61671.rc285342594@nixpkgs.nixlore.dev>
In-Reply-To: <61671.rc285342584@nixpkgs.nixlore.dev>
References: <61671@nixpkgs.nixlore.dev> <61671.rc285342584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61671#discussion_r285342594
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -319,6 +321,7 @@ in
>                  mkdir -m 0700 -p ${cfg.dataDir}
>                  chown -R ${cfg.user} ${cfg.dataDir}
>                  ${mysql}/bin/mysql_install_db --defaults-file=/etc/my.cnf ${installOptions}
> +                ${optionalString (cfg.replication.role == "master" || cfg.replication.role == "slave") "rm ${cfg.dataDir}/mysql-bin-${toString cfg.replication.serverId}.*"}

also cc @grahamc here.
