From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Sun, 02 Jun 2019 13:06:05 +0000
Message-ID: <61923.rc289641806@nixpkgs.nixlore.dev>
In-Reply-To: <61923.patch.7145cf224c3e@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev> <61923.patch.7145cf224c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#discussion_r289641806
X-GitHub-Login: Ma27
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

Can you explain to me why this is needed? I'm not sure if I get why this is necessary :)
