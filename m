From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysqlBackup service: Grant privileges to backup user
Date: Tue, 26 Sep 2017 15:18:26 +0000
Message-ID: <29703.rc141089705@nixpkgs.nixlore.dev>
In-Reply-To: <29703.rc141021913@nixpkgs.nixlore.dev>
References: <29703@nixpkgs.nixlore.dev> <29703.rc141021913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29703#discussion_r141089705
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql-backup.nix b/nixos/tests/mysql-backup.nix
> @@ -0,0 +1,61 @@
> [...]
> +          inherit user;
> +        };
> +      };
> +  in {
> +    one   = mkNode { package = pkgs.mysql;   user = "mysqlbackup"; };
> +    two   = mkNode { package = pkgs.mariadb; user = "mysqlbackup"; };
> +    three = mkNode { package = pkgs.mysql;   user = "mybackup"; };
> +    four  = mkNode { package = pkgs.mariadb; user = "mybackup"; };

Good point. 🤔  What I can think of:

1. Someone creates mutliple instances of this (via custom derivations or something? Is that possible?) to have a different set of databases backed up with separate users to separate locations.

2. Someone backs up multiple things to `/var/backup` apart from databases and wants to use the same user for everything, to be able to take all what's there to another host via SSH. But in that case, I'd say it would be better to leave the `mysqlbackup` user as is, and have a general `backup` group to which all of `/var/backup` belongs to or something.

Especially in case it's not easily possible to have multiple instances, I think I'd prefer to see `mysqlBackup` as encapsulated service that always has that own `mysqlbackup` user which is only dumping databases to disk, and nothing else.
