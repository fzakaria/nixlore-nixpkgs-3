From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: 10.2.16 -> 10.2.17
Date: Sat, 18 Aug 2018 06:59:49 +0000
Message-ID: <45199.rc211067385@nixpkgs.nixlore.dev>
In-Reply-To: <45199.patch.3892256e7ff8@nixpkgs.nixlore.dev>
References: <45199@nixpkgs.nixlore.dev> <45199.patch.3892256e7ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45199#discussion_r211067385
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql.nix b/nixos/tests/mysql.nix
> @@ -1,24 +1,34 @@
> [...]
> -  name = "mysql";
> -  meta = with pkgs.stdenv.lib.maintainers; {
> -    maintainers = [ eelco chaoflow shlevy ];
> +{ system ? builtins.currentSystem }:
> +with import ../lib/testing.nix { inherit system; };
> +let
> +  packages = {
> +    mysql = pkgs.mysql;

I suppose you don't know:
```
nix-repl> mysql.name
"mariadb-10.2.16"
```
