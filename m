From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysqlBackup service: Grant privileges to backup user
Date: Sun, 24 Sep 2017 19:15:29 +0000
Message-ID: <29703.rc140664948@nixpkgs.nixlore.dev>
In-Reply-To: <29703.patch.a44e3b7ec735@nixpkgs.nixlore.dev>
References: <29703@nixpkgs.nixlore.dev> <29703.patch.a44e3b7ec735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29703#discussion_r140664948
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
> @@ -76,6 +76,15 @@ in
> [...]
> +    services.mysql.ensureUsers = [{
> +      name = config.services.mysqlBackup.user;
> +      ensurePermissions = with lib;
> +        let
> +          privs = "SELECT, SHOW VIEW, TRIGGER, LOCK TABLES";
> +          grant = db: nameValuePair "${db}.*" privs;
> +        in
> +          listToAttrs (map grant config.services.mysqlBackup.databases);

Didn't think of that use case to reduce permissions to a dynamic set of tables, but I think it's nicely expressed and can serve as a template for other cases where this might be required. 👍
