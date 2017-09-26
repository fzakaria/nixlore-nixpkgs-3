From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysqlBackup service: Grant privileges to backup user
Date: Tue, 26 Sep 2017 20:39:05 +0000
Message-ID: <29703.rc141177385@nixpkgs.nixlore.dev>
In-Reply-To: <29703.rc141021913@nixpkgs.nixlore.dev>
References: <29703@nixpkgs.nixlore.dev> <29703.rc141021913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29703#discussion_r141177385
X-GitHub-Login: Mic92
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

ok. then just remove the tests.
