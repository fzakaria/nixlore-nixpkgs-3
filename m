From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mysql: don't run parts of mysqld.service as root
Date: Thu, 16 May 2019 12:15:20 +0000
Message-ID: <61589.rc284675755@nixpkgs.nixlore.dev>
In-Reply-To: <61589.patch.5ea7a3eb211d@nixpkgs.nixlore.dev>
References: <61589@nixpkgs.nixlore.dev> <61589.patch.5ea7a3eb211d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61589#discussion_r284675755
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -313,68 +318,71 @@ in
> [...]
> +        postStart =
> +          let
> +            # wait until mysqld.sock shows up
> +            # TODO: can we be sure this is in /run/mysqld? or does this depend on pidDir?
> +            cmdWatchForMysqlSocket = ''
> +              # Wait until the MySQL server is available for use
> +              count=0
> +              while [ ! -e /run/mysqld/mysqld.sock ]

As stated above, I'm not sure whether this is always `/run/mysqld` - it doesn't look like this depends on `pidDir`.
