From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Sat, 31 Aug 2019 10:25:02 +0000
Message-ID: <65222.rc319719191@nixpkgs.nixlore.dev>
In-Reply-To: <65222.patch.e2bd6558228d@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev> <65222.patch.e2bd6558228d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#discussion_r319719191
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/galera/default.nix b/pkgs/servers/sql/mariadb/galera/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +let
> +  galeraLibs = buildEnv {
> +    name = "galera-lib-inputs-united";
> +    paths = [ openssl.out boost check ];
> +  };
> +
> +in stdenv.mkDerivation rec {

move pname into the let block and inherit it and then you can drop the rec on the attrSet.
