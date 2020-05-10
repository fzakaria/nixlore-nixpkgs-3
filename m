From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.22 -> 10.4.12
Date: Sun, 10 May 2020 19:14:26 +0000
Message-ID: <86900.rc422686926@nixpkgs.nixlore.dev>
In-Reply-To: <86900.rc422684918@nixpkgs.nixlore.dev>
References: <86900@nixpkgs.nixlore.dev> <86900.rc422684918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86900#discussion_r422686926
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql/mariadb-galera-mariabackup.nix b/nixos/tests/mysql/mariadb-galera-mariabackup.nix
> @@ -184,40 +184,40 @@ in {
>      galera_03.wait_for_unit("mysql")
>      galera_03.wait_for_open_port(3306)
>      galera_02.succeed(
> -        "sudo -u testuser mysql -u root -e 'use testdb; select test_id from db1;' -N | grep 37"

 MariaDB 10.4 introduces a number of changes to the authentication process, intended to make things easier and more intuitive. See https://mariadb.com/kb/en/authentication-from-mariadb-104.
Added to release notes.
