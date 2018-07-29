From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Sun, 29 Jul 2018 21:16:19 +0000
Message-ID: <43282.rc205987319@nixpkgs.nixlore.dev>
In-Reply-To: <43282.patch.bd40c92c2c3c@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev> <43282.patch.bd40c92c2c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#discussion_r205987319
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/oh-my-zsh.nix b/nixos/modules/programs/zsh/oh-my-zsh.nix
> @@ -60,23 +68,32 @@ in
> [...]
>      };
>  
> -    config = mkIf cfg.enable {
> +    config = with builtins; mkIf cfg.enable (let
> +
> +      custom = if cfg.custom != null then cfg.custom else
> +        if length (cfg.customPkgs) == 0 then null else
> +        if length (cfg.customPkgs) == 1 then head cfg.customPkgs else pkgs.buildEnv {

Nit: Parens can be removed
