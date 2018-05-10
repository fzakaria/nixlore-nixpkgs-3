From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/mysqlbackup: fix non-deterministic failure
Date: Thu, 10 May 2018 07:49:03 +0000
Message-ID: <40258.rc187262934@nixpkgs.nixlore.dev>
In-Reply-To: <40258.rc187260006@nixpkgs.nixlore.dev>
References: <40258@nixpkgs.nixlore.dev> <40258.rc187260006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40258#discussion_r187262934
X-GitHub-Login: xeji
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

This is not necessary on Hydra. It's useful for repeated test runs on a local machine using `nixos-test-driver` because the disk image isn't rebuilt in that case and the file persists.
