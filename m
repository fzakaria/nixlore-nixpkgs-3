From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: enable sandbox mode
Date: Mon, 08 Jun 2020 15:02:36 +0000
Message-ID: <87833.rc436777784@nixpkgs.nixlore.dev>
In-Reply-To: <87833.rc435850821@nixpkgs.nixlore.dev>
References: <87833@nixpkgs.nixlore.dev> <87833.rc435850821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87833#discussion_r436777784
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

Since the `cfg.user` user isn't `root` my opinion is that `ProtectSystem = "full";` is sufficient. If the `cfg.user` has rights on any other path it is because the sysadmin has explicitly granted it already.
