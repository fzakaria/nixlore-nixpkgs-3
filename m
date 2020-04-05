From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add check mariadb galera cluster
Date: Sun, 05 Apr 2020 10:41:08 +0000
Message-ID: <84136.rc403682955@nixpkgs.nixlore.dev>
In-Reply-To: <84136.patch.300c3f99905a@nixpkgs.nixlore.dev>
References: <84136@nixpkgs.nixlore.dev> <84136.patch.300c3f99905a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84136#discussion_r403682955
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -193,9 +193,10 @@ in
>    munin = handleTest ./munin.nix {};
>    mutableUsers = handleTest ./mutable-users.nix {};
>    mxisd = handleTest ./mxisd.nix {};
> -  mysql = handleTest ./mysql.nix {};
> -  mysqlBackup = handleTest ./mysql-backup.nix {};
> -  mysqlReplication = handleTest ./mysql-replication.nix {};
> +  mysql = handleTest ./mysql/mysql.nix {};
> +  mysql-autobackup = handleTest ./mysql/mysql-autobackup.nix {};

Can you put the rename of the test attributes into the first commit (the one that also moves files around), and the addition of the galera test into a second one?
