From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: fix mysqlReplication test
Date: Sun, 13 Oct 2019 11:39:19 +0000
Message-ID: <61671.rc334274533@nixpkgs.nixlore.dev>
In-Reply-To: <61671.rc334272981@nixpkgs.nixlore.dev>
References: <61671@nixpkgs.nixlore.dev> <61671.rc334272981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61671#discussion_r334274533
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -273,6 +273,9 @@ in
>        datadir = ${cfg.dataDir}
>        ${optionalString (cfg.bind != null) "bind-address = ${cfg.bind}" }
>        ${optionalString (cfg.replication.role == "master" || cfg.replication.role == "slave") "log-bin=mysql-bin"}
> +      ${optionalString (cfg.replication.role == "master" || cfg.replication.role == "slave") "log-bin=mysql-bin-${toString cfg.replication.serverId}"}

Thanks, removed duplicate
