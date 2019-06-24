From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zoneminder: fix some issues with database.createLocally option
Date: Mon, 24 Jun 2019 15:38:19 +0000
Message-ID: <63622.rc296786572@nixpkgs.nixlore.dev>
In-Reply-To: <63622.patch.74ff20fae740@nixpkgs.nixlore.dev>
References: <63622@nixpkgs.nixlore.dev> <63622.patch.74ff20fae740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63622#discussion_r296786572
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
> @@ -204,10 +206,9 @@ in {
> [...]
> +        enable = true;
> +        package = lib.mkDefault pkgs.mariadb;
>          ensureDatabases = [ cfg.database.name ];
> -        initialDatabases = [{
> -          inherit (cfg.database) name; schema = "${pkg}/share/zoneminder/db/zm_create.sql";
> -        }];
>          ensureUsers = [{
>            name = cfg.database.username;

```suggestion
           name = user;
```

Because when used locally the Linux user is used for socket authentication as seen in this line:

```
     ZM_DB_USER=${if cfg.database.createLocally then user else cfg.database.username}
```
