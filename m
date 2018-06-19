From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pgbackup: Fix and refactor the postgres backup module
Date: Tue, 19 Jun 2018 09:07:14 +0000
Message-ID: <42133.rc196347386@nixpkgs.nixlore.dev>
In-Reply-To: <42133.rc196346644@nixpkgs.nixlore.dev>
References: <42133@nixpkgs.nixlore.dev> <42133.rc196346644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42133#discussion_r196347386
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
> @@ -28,9 +51,9 @@ in
>        };
>  
>        period = mkOption {
> -        default = "15 01 * * *";
> +        default = "*-*-* 01:15:00";

`startAt` could be alternative.
