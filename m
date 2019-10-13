From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: fix mysqlReplication test
Date: Sun, 13 Oct 2019 10:51:18 +0000
Message-ID: <61671.rc334272960@nixpkgs.nixlore.dev>
In-Reply-To: <61671.patch.632f69e48579@nixpkgs.nixlore.dev>
References: <61671@nixpkgs.nixlore.dev> <61671.patch.632f69e48579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61671#discussion_r334272960
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -273,6 +273,9 @@ in
>        datadir = ${cfg.dataDir}
>        ${optionalString (cfg.bind != null) "bind-address = ${cfg.bind}" }
>        ${optionalString (cfg.replication.role == "master" || cfg.replication.role == "slave") "log-bin=mysql-bin"}

shouldn't this line now be removed?
