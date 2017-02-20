From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 2.0.0
Date: Mon, 20 Feb 2017 10:17:49 +0000
Message-ID: <22897.rc101984629@nixpkgs.nixlore.dev>
In-Reply-To: <22897.rc101737982@nixpkgs.nixlore.dev>
References: <22897@nixpkgs.nixlore.dev> <22897.rc101737982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22897#discussion_r101984629
X-GitHub-Login: timor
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

Using versionAtLeast would include any later versions, not only 2.x builds.  Is that a problem?
