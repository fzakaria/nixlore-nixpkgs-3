From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Sun, 01 Sep 2019 09:35:11 +0000
Message-ID: <66274.rc319751420@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc315694937@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc315694937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r319751420
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -92,14 +92,64 @@ in
>          '';
>        };
>  
> -      ensureDatabases = mkOption {
> -        type = types.listOf types.str;
> +      createDatabases = mkOption {

This was resolved by moving the necessary stuff from the postgres module over to the gitlab module: we now inject what's needed into `systemd.services.postgresql.postStart` from there. The hope is that a better general database api will make this redundant by 20.03.
