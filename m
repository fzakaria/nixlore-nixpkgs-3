From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: enable sandbox mode
Date: Fri, 05 Jun 2020 11:54:43 +0000
Message-ID: <87833.rc435871207@nixpkgs.nixlore.dev>
In-Reply-To: <87833.rc435850821@nixpkgs.nixlore.dev>
References: <87833@nixpkgs.nixlore.dev> <87833.rc435850821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87833#discussion_r435871207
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

Ah, right. Maybe we should drop that one then. The `cfg.user` user only has write access to `cfg.dataDir` anyways, unless the user has specified otherwise.

EDIT: or set the value to `full`.
