From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add check mariadb galera cluster
Date: Fri, 03 Apr 2020 15:04:23 +0000
Message-ID: <84136.rc403070690@nixpkgs.nixlore.dev>
In-Reply-To: <84136@nixpkgs.nixlore.dev>
References: <84136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84136#discussion_r403070690
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql/mariadb-galera.nix b/nixos/tests/mysql/mariadb-galera.nix
> @@ -0,0 +1,290 @@
> [...]
> +          name = "testuser";
> +          ensurePermissions = {
> +            "testdb.*" = "ALL PRIVILEGES";
> +          };
> +        }];
> +        initialScript = pkgs.writeText "mariadb-init.sql" ''
> +          GRANT ALL PRIVILEGES ON *.* TO 'check_repl'@'localhost' IDENTIFIED BY 'check_pass' WITH GRANT OPTION;
> +          GRANT ALL PRIVILEGES ON *.* TO 'check_repl'@'192.168.1.1' IDENTIFIED BY 'check_pass' WITH GRANT OPTION;

isn't that equivalent to localhost? if it's required due to other reasons, probably worth adding a comment.
