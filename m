From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add settings option
Date: Sat, 25 Apr 2020 21:59:13 +0000
Message-ID: <85904.rc415153005@nixpkgs.nixlore.dev>
In-Reply-To: <85904.patch.218049c5c208@nixpkgs.nixlore.dev>
References: <85904@nixpkgs.nixlore.dev> <85904.patch.218049c5c208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85904#discussion_r415153005
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -435,9 +474,12 @@ in
> [...]
> -    warnings = optional (cfg.database.password != "")
> -      ''config.services.gitea.database.password will be stored as plaintext
> -        in the Nix store. Use database.passwordFile instead.'';
> +    warnings =
> +      optional (cfg.database.password != "") ''
> +        config.services.gitea.database.password will be stored as plaintext in the Nix store. Use database.passwordFile instead.'' ++
> +      optional (cfg.extraConfig != null) ''
> +        services.gitea.`extraConfig` is deprecated, please use services.gitea.`settings`.

One tiny thing here is that I'd change `config.services.gitea.database.password` to `services.gitea.database.password` for consistency
