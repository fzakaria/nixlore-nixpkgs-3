From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: change location configuration file to /etc/my.cnf
Date: Sun, 02 Dec 2018 22:52:25 +0000
Message-ID: <51314.rc238118715@nixpkgs.nixlore.dev>
In-Reply-To: <51314.patch.953be3e28345@nixpkgs.nixlore.dev>
References: <51314@nixpkgs.nixlore.dev> <51314.patch.953be3e28345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51314#discussion_r238118715
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -263,7 +263,7 @@ in
>              if ! test -e ${cfg.dataDir}/mysql; then
>                  mkdir -m 0700 -p ${cfg.dataDir}
>                  chown -R ${cfg.user} ${cfg.dataDir}
> -                ${mysql}/bin/mysql_install_db ${installOptions}
> +                ${mysql}/bin/mysql_install_db --defaults-file=/etc/my.cnf ${installOptions}
>                  touch /tmp/mysql_init

I wonder why it has this touch command in `/tmp`. It is not used anywhere.
