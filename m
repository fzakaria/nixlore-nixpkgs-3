From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add settings and configFile option
Date: Sun, 08 Mar 2020 17:56:00 +0000
Message-ID: <81940.rc389391419@nixpkgs.nixlore.dev>
In-Reply-To: <81940.patch.641b94bdd0b5@nixpkgs.nixlore.dev>
References: <81940@nixpkgs.nixlore.dev> <81940.patch.641b94bdd0b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81940#discussion_r389391419
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -21,6 +21,17 @@ let
>    installOptions =
>      "${mysqldOptions} ${lib.optionalString isMysqlAtLeast57 "--insecure"}";
>  
> +  # slight modification of lib.generators.mkKeyValueDefault: bit of a hack until lib.generators.toINI supports lists
> +  mkKeyValueMysql = {

@Infinisil what are the chances `toINI` is going to get list handling built right in?
