From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.22 -> 10.4.12
Date: Sun, 10 May 2020 18:57:12 +0000
Message-ID: <86900.rc422684918@nixpkgs.nixlore.dev>
In-Reply-To: <86900.patch.963259d4ed34@nixpkgs.nixlore.dev>
References: <86900@nixpkgs.nixlore.dev> <86900.patch.963259d4ed34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86900#discussion_r422684918
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql/mariadb-galera-mariabackup.nix b/nixos/tests/mysql/mariadb-galera-mariabackup.nix
> @@ -184,40 +184,40 @@ in {
>      galera_03.wait_for_unit("mysql")
>      galera_03.wait_for_open_port(3306)
>      galera_02.succeed(
> -        "sudo -u testuser mysql -u root -e 'use testdb; select test_id from db1;' -N | grep 37"

I'd need some context here. Were these tests broken before this PR? Are these changes needed because of the version bump?

In both cases, please add the explanation to the commit message.
