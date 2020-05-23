From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mariadb: 10.4.12 -> 10.4.13
Date: Sat, 23 May 2020 12:34:02 +0000
Message-ID: <87878.rc429542273@nixpkgs.nixlore.dev>
In-Reply-To: <87878.rc429537537@nixpkgs.nixlore.dev>
References: <87878@nixpkgs.nixlore.dev> <87878.rc429537537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87878#discussion_r429542273
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -471,7 +468,7 @@ in
>  
>                  ${concatMapStrings (user:
>                    ''
> -                    ( echo "CREATE USER IF NOT EXISTS '${user.name}'@'localhost' IDENTIFIED WITH ${if isMariaDB then "unix_socket" else "auth_socket"};"
> +                    ( echo "CREATE USER IF NOT EXISTS '${user.name}'@'localhost' IDENTIFIED WITH unix_socket;"

Oops, don`t need this commit. Fixed.
