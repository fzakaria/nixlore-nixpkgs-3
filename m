From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add check mariadb galera cluster
Date: Fri, 03 Apr 2020 15:01:40 +0000
Message-ID: <84136.rc403068834@nixpkgs.nixlore.dev>
In-Reply-To: <84136.patch.300c3f99905a@nixpkgs.nixlore.dev>
References: <84136@nixpkgs.nixlore.dev> <84136.patch.300c3f99905a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84136#discussion_r403068834
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -193,9 +194,9 @@ in
> [...]
>    mutableUsers = handleTest ./mutable-users.nix {};
>    mxisd = handleTest ./mxisd.nix {};
> -  mysql = handleTest ./mysql.nix {};
> -  mysqlBackup = handleTest ./mysql-backup.nix {};
> -  mysqlReplication = handleTest ./mysql-replication.nix {};
> +  mysql = handleTest ./mysql/mysql.nix {};
> +  mysqlBackup = handleTest ./mysql/mysql-backup.nix {};
> +  mysqlReplication = handleTest ./mysql/mysql-replication.nix {};

```suggestion
  mysql-replication = handleTest ./mysql/mysql-replication.nix {};
```
