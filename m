From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zoneminder: fix some issues with database.createLocally option
Date: Tue, 25 Jun 2019 07:13:50 +0000
Message-ID: <63622.rc297037634@nixpkgs.nixlore.dev>
In-Reply-To: <63622.rc296786572@nixpkgs.nixlore.dev>
References: <63622@nixpkgs.nixlore.dev> <63622.rc296786572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63622#discussion_r297037634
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

Then you have to revert the comment `Not used if <literal>createLocally</literal> is set.` for the database username.
And I'd also default it to the Linux user if `createLocally` ist set, for conenience.
