From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: enable sandbox mode
Date: Fri, 05 Jun 2020 11:07:11 +0000
Message-ID: <87833.rc435850821@nixpkgs.nixlore.dev>
In-Reply-To: <87833.patch.eed170d9ab64@nixpkgs.nixlore.dev>
References: <87833@nixpkgs.nixlore.dev> <87833.patch.eed170d9ab64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87833#discussion_r435850821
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

With the service running as a non `root` user, `NoNewPrivileges` `RestrictSUIDSGID`, `ProtectHome`, `PrivateTmp`, and `PrivateMounts` all set I don't see the value of `ReadWritePaths` here. Seems to just cause hassle to the user for a very normal process: `LOAD DATA INFILE`. I would suggest removing this option. I think all the other options are pretty good, though.

I'd like to test this out.
