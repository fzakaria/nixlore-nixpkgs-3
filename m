From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Wed, 21 Aug 2019 16:30:11 +0000
Message-ID: <66274.rc316282502@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc315694937@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc315694937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r316282502
X-GitHub-Login: flokli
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

It's about more generalizing the database part in each nixos module, see the discussion starting at https://github.com/NixOS/nixpkgs/pull/56720#issuecomment-473255201.
