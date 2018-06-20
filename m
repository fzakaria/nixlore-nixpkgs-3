From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pgbackup: Fix and refactor the postgres backup module
Date: Wed, 20 Jun 2018 21:21:04 +0000
Message-ID: <42133.rc196946625@nixpkgs.nixlore.dev>
In-Reply-To: <42133.rc196721178@nixpkgs.nixlore.dev>
References: <42133@nixpkgs.nixlore.dev> <42133.rc196721178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42133#discussion_r196946625
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
> @@ -50,10 +50,10 @@ in {
>          '';
>        };
>  
> -      period = mkOption {
> +      startAt = mkOption {

Probably not, the error message generated from mkRemovedOptionModule should be self-explanatory.
