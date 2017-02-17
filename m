From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 2.0.0
Date: Fri, 17 Feb 2017 11:26:54 +0000
Message-ID: <22897.rc101737982@nixpkgs.nixlore.dev>
In-Reply-To: <22897.patch.f40b96137844@nixpkgs.nixlore.dev>
References: <22897@nixpkgs.nixlore.dev> <22897.patch.f40b96137844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22897#discussion_r101737982
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/couchdb.nix b/nixos/modules/services/databases/couchdb.nix
> @@ -4,20 +4,29 @@ with lib;
>  
>  let
>    cfg = config.services.couchdb;
> -  configFile = pkgs.writeText "couchdb.ini"
> +  useVersion2 = strings.hasPrefix "2" (builtins.parseDrvName cfg.package.name).version;

There is `versionOlder` and `versionAtLeast` in lib. (https://github.com/NixOS/nixpkgs/blob/master/lib/strings.nix#L343-L363)
