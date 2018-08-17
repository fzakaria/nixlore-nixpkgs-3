From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: 10.2.16 -> 10.2.17
Date: Fri, 17 Aug 2018 15:12:05 +0000
Message-ID: <45199.rc210941888@nixpkgs.nixlore.dev>
In-Reply-To: <45199.rc210860171@nixpkgs.nixlore.dev>
References: <45199@nixpkgs.nixlore.dev> <45199.rc210860171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45199#discussion_r210941888
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql.nix b/nixos/tests/mysql.nix
> @@ -1,24 +1,34 @@
> [...]
> +    nodes = {
> +      master =
> +        { pkgs, ... }:
> +
> +        {
> +          services.mysql.enable = true;
> +          services.mysql.initialDatabases = [ { name = "testdb"; schema = ./testdb.sql; } ];
> +          services.mysql.package = pkgs.mysql;

Ups, I changed it :)
