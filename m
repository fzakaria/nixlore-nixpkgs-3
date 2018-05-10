From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/mysqlbackup: fix non-deterministic failure
Date: Thu, 10 May 2018 07:31:03 +0000
Message-ID: <40258.rc187260006@nixpkgs.nixlore.dev>
In-Reply-To: <40258.patch.0b1237b4de19@nixpkgs.nixlore.dev>
References: <40258@nixpkgs.nixlore.dev> <40258.patch.0b1237b4de19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40258#discussion_r187260006
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql-backup.nix b/nixos/tests/mysql-backup.nix
> @@ -23,17 +23,24 @@ import ./make-test.nix ({ pkgs, ... } : {
>    testScript =
>      '' startAll;
>  
> +       # delete backup file that may be left over from a previous run
> +       $master->execute("rm -f /var/backup/mysql/testdb.gz");

In case the service run just before the test or when does it happen?
