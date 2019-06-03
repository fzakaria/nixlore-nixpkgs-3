From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Mon, 03 Jun 2019 14:09:42 +0000
Message-ID: <61923.rc289863586@nixpkgs.nixlore.dev>
In-Reply-To: <61923.patch.7145cf224c3e@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev> <61923.patch.7145cf224c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#discussion_r289863586
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -159,7 +159,8 @@ in
>  
>          socket = mkOption {
>            type = types.nullOr types.path;
> -          default = null;
> +          default = if (cfg.database.createDatabase && usePostgresql) then "/run/postgresql" else if (cfg.database.createDatabase && useMysql) then "/run/mysqld/mysqld.sock" else null;
> +          defaultText = "null";

Isn't this a bit misleading when generating docs for a system with gitea and postgresql?
