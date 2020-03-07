From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add settings and configFile option
Date: Sat, 07 Mar 2020 01:51:54 +0000
Message-ID: <81940.rc389216151@nixpkgs.nixlore.dev>
In-Reply-To: <81940.patch.641b94bdd0b5@nixpkgs.nixlore.dev>
References: <81940@nixpkgs.nixlore.dev> <81940.patch.641b94bdd0b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81940#discussion_r389216151
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -76,9 +78,40 @@ in
> [...]
> +          List of plugins to load automatically. Refer to
> +          <link xlink:href="https://mariadb.com/kb/en/plugin-overview/#installing-a-plugin-with-plugin-load-add"/>
> +          for details.
> +        '';
> +        example = [ "server_audit" "ed25519=auth_ed25519" ];
> +      };
> +
> +      config = mkOption {

Should be named `settings` from NixOS/rfcs#42
