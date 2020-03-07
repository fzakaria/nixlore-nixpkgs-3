From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add settings and configFile option
Date: Sat, 07 Mar 2020 11:18:16 +0000
Message-ID: <81940.rc389247525@nixpkgs.nixlore.dev>
In-Reply-To: <81940.rc389223604@nixpkgs.nixlore.dev>
References: <81940@nixpkgs.nixlore.dev> <81940.rc389223604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81940#discussion_r389247525
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -252,10 +286,30 @@ in
> [...]
>        mkDefault (if versionAtLeast config.system.stateVersion "17.09" then "/var/lib/mysql"
>                   else "/var/mysql");
>  
> +    services.mysql.plugins = optional (cfg.ensureUsers != []) "auth_socket.so";
> +
> +    services.mysql.settings.mysqld = mkMerge [
> +      {
> +        basedir = "${cfg.package}";

Oh, never mind then, I guess it would need a `types.package` in the `oneOf` listing for it to work. Though one could argue that the `str` type is at fault for not accepting string-coercible types.
