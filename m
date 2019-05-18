From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: fix mysqlReplication test
Date: Sat, 18 May 2019 13:32:43 +0000
Message-ID: <61671.rc285342584@nixpkgs.nixlore.dev>
In-Reply-To: <61671.patch.632f69e48579@nixpkgs.nixlore.dev>
References: <61671@nixpkgs.nixlore.dev> <61671.patch.632f69e48579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61671#discussion_r285342584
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

I'm not so sure about whether we should it like that.

Of course, it'll only get triggered when there was no "mysql" database before, maybe to fixup something done "wrongly" in the `mysql_install_db` script.
https://github.com/NixOS/nixpkgs/pull/51314#issuecomment-493660001 suggests that `mysql_install_db` should be run without having `log-bin=mysql-bin` specified, and this command seems to remove the binary log - but I'm no mysql expert here.

One cleaner way to do this would be to to run `mysql_install_db` with a custom configuration that doesn't enable the binary log (but all other options).

Is there some upstream documentation that at least briefly mentions the issues we're experiencing? Or is the behaviour a bug upstream, and running mysql without `log-bin` for `mysql_install_db` a workaround?

Maybe we only need to disable the binary log when installing the slave nodes?

I'd be nice if our module would support changing from a single node mysql server to one with some slave nodes, so it might be worth investing some time here…
