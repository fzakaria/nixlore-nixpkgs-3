From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: enable sandbox mode
Date: Wed, 10 Jun 2020 01:19:57 +0000
Message-ID: <87833.rc437807328@nixpkgs.nixlore.dev>
In-Reply-To: <87833.rc435850821@nixpkgs.nixlore.dev>
References: <87833@nixpkgs.nixlore.dev> <87833.rc435850821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87833#discussion_r437807328
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -482,6 +479,35 @@ in
> [...]
> +          # User and group
> +          User = cfg.user;
> +          Group = "mysql";
> +          # Runtime directory and mode
> +          RuntimeDirectory = "mysqld";
> +          RuntimeDirectoryMode = "0755";
> +          # Access write directories
> +          ReadWritePaths = [ cfg.dataDir ];

You both make good arguments. After carefully reviewing `mysql` and `systemd` documentation I now also think this is a good idea :+1:
