From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: enable sandbox mode
Date: Fri, 05 Jun 2020 11:34:31 +0000
Message-ID: <87833.rc435862331@nixpkgs.nixlore.dev>
In-Reply-To: <87833.rc435847939@nixpkgs.nixlore.dev>
References: <87833@nixpkgs.nixlore.dev> <87833.rc435847939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87833#discussion_r435862331
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -404,7 +401,7 @@ in
>                    done
>                  ''}
>  
> -                if [ -f /tmp/mysql_init ]
> +                if [ -f ${cfg.dataDir}/mysql_init ]

When initialization a new database, the mysql service restarted. Systemd deletes folder `/tmp/systemd-private-...-mysql.service-...1/tmp` and created new folder `/tmp/systemd-private-...-mysql.service-...2/tmp` without file `mysql_init`.
Error reading `/tmp/mysql_init` and the new database is not initialized
