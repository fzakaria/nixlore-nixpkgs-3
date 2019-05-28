From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Tue, 28 May 2019 22:11:19 +0000
Message-ID: <61923.rc288322993@nixpkgs.nixlore.dev>
In-Reply-To: <61923.patch.7145cf224c3e@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev> <61923.patch.7145cf224c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#discussion_r288322993
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -277,7 +278,40 @@ in
> [...]
>    config = mkIf cfg.enable {
> -    services.postgresql.enable = mkIf usePostgresql (mkDefault true);
> +    services.postgresql = optionalAttrs (usePostgresql && cfg.database.createDatabase) {
> +      enable = mkDefault true;
> +
> +      ensureDatabases = [ cfg.database.name ];
> +      ensureUsers = [
> +        { name = cfg.database.user;

Please add:
```
assertions = [
  { assertion = cfg.database.createLocally -> cfg.database.user = cfg.user;
    message = "services.gitea.database.user must match services.gitea.user if the database is to be automatically provisioned";
  }
];
```
