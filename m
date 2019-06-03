From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Mon, 03 Jun 2019 18:50:08 +0000
Message-ID: <61923.rc289985252@nixpkgs.nixlore.dev>
In-Reply-To: <61923.rc289641806@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev> <61923.rc289641806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#discussion_r289985252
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

Ahh, I see :)
So if I read the code which generates the config correctly, the `socket` option is preferred over `database.host`, right? I'd suggest that we add at least a warning if both are set as they're actually mutually exclusive, right?
