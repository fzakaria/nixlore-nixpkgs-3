From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 2.0.0
Date: Fri, 17 Feb 2017 20:37:51 +0000
Message-ID: <22897.rc101842423@nixpkgs.nixlore.dev>
In-Reply-To: <22897.rc101832932@nixpkgs.nixlore.dev>
References: <22897@nixpkgs.nixlore.dev> <22897.rc101832932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22897#discussion_r101842423
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/couchdb.nix b/nixos/modules/services/databases/couchdb.nix
> @@ -130,7 +139,7 @@ in {
>  
>        configFile = mkOption {
>          type = types.string;
> -        default = "/var/lib/couchdb/couchdb.ini";
> +        default = if useVersion2 then "/var/lib/couchdb/local.ini" else "/var/lib/couchdb/couchdb.ini";

I wanted to use that, but in this case the default depends on another config option. Is that possible?
