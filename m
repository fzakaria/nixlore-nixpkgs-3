From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/roundcube: security improvements
Date: Tue, 14 Jan 2020 00:56:10 +0000
Message-ID: <77532.rc366106436@nixpkgs.nixlore.dev>
In-Reply-To: <77532.patch.b5d692e12336@nixpkgs.nixlore.dev>
References: <77532@nixpkgs.nixlore.dev> <77532.patch.b5d692e12336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77532#discussion_r366106436
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -83,14 +92,22 @@ in
> [...]
>      environment.etc."roundcube/config.inc.php".text = ''
>        <?php
> 
> +      ${lib.optionalString (!localDB) "$password = file_get_contents('${cfg.database.passwordFile}');"}
> +
>        $config = array();
> -      $config['db_dsnw'] = 'pgsql://${cfg.database.username}:${cfg.database.password}@${cfg.database.host}/${cfg.database.dbname}';
> +      $config['db_dsnw'] = 'pgsql://${cfg.database.username}${lib.optionalString (!localDB) ":' . $password '"}@${if localDB then "unix(/run/postgresql)" else cfg.database.host}/${cfg.database.dbname}';

This will cause a syntax in the config.php when having a remote database. Can be fixed like this:

``` diff
-      $config['db_dsnw'] = 'pgsql://${cfg.database.username}${lib.optionalString (!localDB) ":' . $password '"}@${if localDB then "unix(/run/postgresql)" else cfg.database.host}/${cfg.database.dbname}';
+      $config['db_dsnw'] = 'pgsql://${cfg.database.username}${lib.optionalString (!localDB) ":' . $password . '"}@${if localDB then "unix(/run/postgresql)" else cfg.database.host}/${cfg.database.dbname}';
```
