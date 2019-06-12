From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Wed, 12 Jun 2019 23:56:55 +0000
Message-ID: <61923.rc293162163@nixpkgs.nixlore.dev>
In-Reply-To: <61923.rc289641806@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev> <61923.rc289641806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#discussion_r293162163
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

@Ma27 I'm glad you brought it up. It isn't clear exactly how this problem should be solved and there are a couple options. I had previously discussed with @floki the possibility of `services.foo.database` being nullable and the null state would indicate the service should provision a database however the service see fit. I was convinced this might not be flexible enough as the user can no longer specify a database name.

If you have any thoughts I'd love to hear them in https://github.com/NixOS/nixpkgs/issues/62073
