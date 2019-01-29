From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql: add restartTrigger for my.cnf
Date: Tue, 29 Jan 2019 16:52:36 +0000
Message-ID: <54475.rc251921517@nixpkgs.nixlore.dev>
In-Reply-To: <54475.patch.ea02ddc0be53@nixpkgs.nixlore.dev>
References: <54475@nixpkgs.nixlore.dev> <54475.patch.ea02ddc0be53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54475#discussion_r251921517
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -249,6 +249,7 @@ in
>  
>          after = [ "network.target" ];
>          wantedBy = [ "multi-user.target" ];
> +        restartTriggers = [ config.environment.etc."my.cnf".source ];

Is the variable working as you would expect? `config.environment.etc."my.cnf".source` points into /nix/store to a static file. It may work when you set `restartIfChanged` for te service.

I'd guess that `/etc/my.cnf` is the correct thing to put here, however i have not yet debugged restartTriggers.
