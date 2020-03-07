From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add settings and configFile option
Date: Sat, 07 Mar 2020 02:57:19 +0000
Message-ID: <81940.rc389221545@nixpkgs.nixlore.dev>
In-Reply-To: <81940.rc389218545@nixpkgs.nixlore.dev>
References: <81940@nixpkgs.nixlore.dev> <81940.rc389218545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81940#discussion_r389221545
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -21,6 +21,8 @@ let
>    installOptions =
>      "${mysqldOptions} ${lib.optionalString isMysqlAtLeast57 "--insecure"}";
>  
> +  configFile = pkgs.writeText "my.cnf" (generators.toINI {} cfg.config + optionalString (cfg.extraOptions != null) "[mysqld]\n${cfg.extraOptions}");

Yes, sections headers can be repeated any number of times.
