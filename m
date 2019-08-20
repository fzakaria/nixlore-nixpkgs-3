From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Tue, 20 Aug 2019 22:54:40 +0000
Message-ID: <66274.rc315937184@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc315694937@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc315694937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r315937184
X-GitHub-Login: aanderse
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

The name of the option `create` vs `ensure` already says half the story. If I modify the `owner` in `createDatabases` after I've already deployed once the database won't be created as described. Hence the rename to `create` makes sense. This is one reason why `ensureDatabases` is more appealing than `createDatabases`. Another reason being compatibility with `services.mysql.ensureDatabases`.

You'll have to forgive my lack of fluency in `postgresql`, so if what I'm saying is wrong please let me know why. What are the implications of the current implementation of `services.postgresql.ensureDatabases` as it stands if you were to use it in this module?
