From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: Support bootstrapping a Galera cluster
Date: Wed, 23 Jan 2019 22:05:29 +0000
Message-ID: <49497.rc250390916@nixpkgs.nixlore.dev>
In-Reply-To: <49497.rc250365831@nixpkgs.nixlore.dev>
References: <49497@nixpkgs.nixlore.dev> <49497.rc250365831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49497#discussion_r250390916
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -274,7 +274,8 @@ in
>          serviceConfig = {
>            Type = if hasNotify then "notify" else "simple";
>            RuntimeDirectory = "mysqld";
> -          ExecStart = "${mysql}/bin/mysqld --defaults-file=/etc/my.cnf ${mysqldOptions}";
> +          # The last two environment variables are used for starting Galera clusters
> +          ExecStart = "${mysql}/bin/mysqld --defaults-file=/etc/my.cnf ${mysqldOptions} ''$_WSREP_NEW_CLUSTER ''$_WSREP_START_POSITION";

This is a `"` string though, not an indented one (as mentioned in the docs you linked). And in any case, $ itself (without any `{` or other special symbol after it) doesn't need to be escaped in any strings. And the way you did it here, literally `''$_WSREP_NEW_CLUSTER` would be passed as an argument (did you actually test this?). You can experiment with escaping in `nix repl`.

In short: Here you can just use `$_WSREP_NEW_CLUSTER $_WSREP_START_POSITION`

Edit: Oh, you're not the PR OP, just realized this.
