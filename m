From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Sun, 25 Aug 2019 18:40:36 +0000
Message-ID: <66274.rc317409998@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc315694937@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc315694937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r317409998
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

I've implemented owner switching now, so it should be more reproducible.

I don't really know how to address the concern of keeping the interface similar to the mysql one, and at the moment there doesn't seem to be an answer to how the generalized interface would work. I can imagine the following solutions:

1. The interfaces are allowed to differ and the general interface wraps them as necessary
2. The interfaces have to be identical and we add a new `ensureExtensions` option
3. The interfaces have to be identical and we change the mysql module to match the postgresql one
4. We don't touch the postgresql module and come up with a different solution (the original approach, for example)
5. Something else...?

To me, solution 1 and 3 are obviously preferable. Solution 2 would be pretty ugly - extensions are added at database level, not globally. I think it would be a shame not to have `createDatabases`, since it provides an easy way to define database properties that can trivially be extended in the future.
