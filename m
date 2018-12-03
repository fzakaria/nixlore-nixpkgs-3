From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: change location configuration file to /etc/my.cnf
Date: Mon, 03 Dec 2018 05:00:52 +0000
Message-ID: <51314.rc238145105@nixpkgs.nixlore.dev>
In-Reply-To: <51314.rc238118715@nixpkgs.nixlore.dev>
References: <51314@nixpkgs.nixlore.dev> <51314.rc238118715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51314#discussion_r238145105
X-GitHub-Login: Izorkin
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

/tmp/mysql_init used in post-start mysql script. Need to preinstall sql databases.
