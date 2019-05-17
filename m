From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mysql: don't run parts of mysqld.service as root
Date: Fri, 17 May 2019 00:34:53 +0000
Message-ID: <61589.rc284944702@nixpkgs.nixlore.dev>
In-Reply-To: <61589.patch.5ea7a3eb211d@nixpkgs.nixlore.dev>
References: <61589@nixpkgs.nixlore.dev> <61589.patch.5ea7a3eb211d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61589#discussion_r284944702
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -313,68 +318,71 @@ in
> [...]
> -                touch /tmp/mysql_init
> -            fi
> -
> -            mkdir -m 0755 -p ${cfg.pidDir}
> -            chown -R ${cfg.user} ${cfg.pidDir}
> -          '';
> +        preStart = ''
> +        if ! test -e ${cfg.dataDir}/mysql; then

missed an indent
