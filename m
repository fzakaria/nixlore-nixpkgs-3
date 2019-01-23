From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: Support bootstrapping a Galera cluster
Date: Wed, 23 Jan 2019 21:55:28 +0000
Message-ID: <49497.rc250387708@nixpkgs.nixlore.dev>
In-Reply-To: <49497.rc250365831@nixpkgs.nixlore.dev>
References: <49497@nixpkgs.nixlore.dev> <49497.rc250365831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49497#discussion_r250387708
X-GitHub-Login: ajs124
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

> $ can be escaped by prefixing it with ''

[source](https://nixos.org/nix/manual/#ssec-values)
