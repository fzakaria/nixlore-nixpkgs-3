From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitlab: Fix databaseCreateLocally evaluation and operation
Date: Tue, 24 Sep 2019 10:13:31 +0000
Message-ID: <69344.rc327534395@nixpkgs.nixlore.dev>
In-Reply-To: <69344.patch.58a75024211a@nixpkgs.nixlore.dev>
References: <69344@nixpkgs.nixlore.dev> <69344.patch.58a75024211a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69344#discussion_r327534395
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -7,6 +7,11 @@ let
>  
>    ruby = cfg.packages.gitlab.ruby;
>  
> +  postgresqlPackage = if config.services.postgresql.enable == true then

```suggestion
  postgresqlPackage = if config.services.postgresql.enable then
```
