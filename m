From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Wed, 21 Aug 2019 14:15:48 +0000
Message-ID: <66274.rc316209791@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc315694937@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc315694937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r316209791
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

The name was actually chosen because I wanted to implement it in a backwards compatible way, but if you would prefer it, I can keep the `ensureDatabases` name, since I think the backwards compatibility should be dropped anyway. One reason to keep the `createDatabases` name would, as you hint at, be to differentiate it to `services.mysql.ensureDatabases`; I don't see why the functionality of the postgres module should be held back to be compatible with the mysql module.

What I could do is to implement owner switching - I didn't really have time to research it before, but it seems doable. That should get it up to the same level of reproducibility as `ensureDatabases`.
