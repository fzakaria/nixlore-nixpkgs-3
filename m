From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/mysqlbackup: fix non-deterministic failure
Date: Thu, 10 May 2018 07:32:11 +0000
Message-ID: <40258.rc187260181@nixpkgs.nixlore.dev>
In-Reply-To: <40258.patch.0b1237b4de19@nixpkgs.nixlore.dev>
References: <40258@nixpkgs.nixlore.dev> <40258.patch.0b1237b4de19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40258#discussion_r187260181
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql-backup.nix b/nixos/tests/mysql-backup.nix
> @@ -23,17 +23,24 @@ import ./make-test.nix ({ pkgs, ... } : {
> [...]
> +       # delete backup file that may be left over from a previous run
> +       $master->execute("rm -f /var/backup/mysql/testdb.gz");
> +
>         # Need to have mysql started so that it can be populated with data.
>         $master->waitForUnit("mysql.service");
>  
>         # Wait for testdb to be populated.
>         $master->sleep(10);

Is there way to replace this by a command that checks if the database have been added?
