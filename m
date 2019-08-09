From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Fri, 09 Aug 2019 09:52:52 +0000
Message-ID: <66346.rc312408615@nixpkgs.nixlore.dev>
In-Reply-To: <66346.rc312343962@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.rc312343962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r312408615
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -47,26 +47,26 @@ in
> [...]
>          default = [ "ldap:///" ];
>          description = "URL list slapd should listen on.";
>          example = [ "ldaps:///" ];
>        };
>  
>        dataDir = mkOption {
> -        type = types.string;
> +        type = types.str;

Same reason for maybe not using `path` here.

Tbh, maybe `types.path` should be an alias for `types.str`
