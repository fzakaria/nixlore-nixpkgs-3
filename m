From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 2.0.0
Date: Fri, 17 Feb 2017 11:27:55 +0000
Message-ID: <22897.rc101738144@nixpkgs.nixlore.dev>
In-Reply-To: <22897.patch.f40b96137844@nixpkgs.nixlore.dev>
References: <22897@nixpkgs.nixlore.dev> <22897.patch.f40b96137844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22897#discussion_r101738144
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/couchdb.nix b/nixos/modules/services/databases/couchdb.nix
> @@ -170,11 +182,20 @@ in {
>          fi
>          '';
>  
> +      environment = mkIf useVersion2 {
> +	# we are actually specifying 4 configuration files:

indentation is off
