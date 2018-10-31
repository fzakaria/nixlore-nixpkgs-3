From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: Support bootstrapping a Galera cluster
Date: Wed, 31 Oct 2018 00:23:33 +0000
Message-ID: <49497.rc229531311@nixpkgs.nixlore.dev>
In-Reply-To: <49497.patch.9a1b53304a39@nixpkgs.nixlore.dev>
References: <49497@nixpkgs.nixlore.dev> <49497.patch.9a1b53304a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49497#discussion_r229531311
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -263,7 +263,7 @@ in
>          serviceConfig = {
>            Type = if hasNotify then "notify" else "simple";
>            RuntimeDirectory = "mysqld";
> -          ExecStart = "${mysql}/bin/mysqld --defaults-extra-file=${myCnf} ${mysqldOptions}";
> +          ExecStart = "${mysql}/bin/mysqld --defaults-extra-file=${myCnf} ${mysqldOptions} ''$_WSREP_NEW_CLUSTER ''$_WSREP_START_POSITION";

Should be fine for backport. Can you also add a comment above since it is not so obvious that this is used by galera replication?
