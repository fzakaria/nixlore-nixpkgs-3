From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documize-module: refactor and add more options
Date: Sat, 27 Apr 2019 22:09:36 +0000
Message-ID: <60309.rc279169978@nixpkgs.nixlore.dev>
In-Reply-To: <60309.patch.5fb48557f571@nixpkgs.nixlore.dev>
References: <60309@nixpkgs.nixlore.dev> <60309.patch.5fb48557f571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60309#discussion_r279169978
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/documize.nix b/nixos/modules/services/web-apps/documize.nix
> @@ -3,65 +3,119 @@
> [...]
> -          DynamicUser = "yes";
> -        };
> +    db = mkOption {
> +      type = types.str;
> +      description = ''
> +        Database specific connection string for example:
> +        MySQL/Percona/MariaDB: `user:password@tcp(host:3306)/documize`
> +        MySQLv8+: `user:password@tcp(host:3306)/documize?allowNativePasswords=true`

IIRC docbook doesn't recognize backticks for highlighting. Hence `<literal>user:password@...</literal>` may fit better here.
