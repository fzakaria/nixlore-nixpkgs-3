From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Tue, 11 Jun 2019 00:26:41 +0000
Message-ID: <61923.rc292239066@nixpkgs.nixlore.dev>
In-Reply-To: <61923.rc289641806@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev> <61923.rc289641806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#discussion_r292239066
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -277,7 +278,46 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> -    services.postgresql.enable = mkIf usePostgresql (mkDefault true);
> +    assertions = [
> +      { assertion = cfg.database.createDatabase -> cfg.database.user == cfg.user;
> +        message = "services.gitea.database.user must match services.gitea.user if the database is to be automatically provisioned";

The `host` option isn't nullable, so we can't really check. As for making the `host` option nullable... if we do that it raises the question as to why `port`, `password`, `passwordFile`, `user`, and 'path` aren't nullable either as they won't be used.

I'm not sure I gave you a great answer but I think that is a problem to be solved in a separate PR anyways.
