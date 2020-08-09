From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mysql: split database provisioning into a separate systemd unit
Date: Sun, 09 Aug 2020 10:55:26 +0000
Message-ID: <81432.rc467568431@nixpkgs.nixlore.dev>
In-Reply-To: <81432.rc467545982@nixpkgs.nixlore.dev>
References: <81432@nixpkgs.nixlore.dev> <81432.rc467545982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81432#discussion_r467568431
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -338,47 +396,61 @@ in
> [...]
>            Restart = "on-abort";
>            RestartSec = "5s";
> +          User = cfg.user;
> +          Group = cfg.group;
> +          RuntimeDirectory = "mysqld";
> +          RuntimeDirectoryMode = "0755";
> +          # Access write directories
> +          ReadWritePaths = [ cfg.dataDir ];

No. This needs to run as `root`. This has no need to write to any directories. This runs after main service so `RuntimeDirectory` exists.
