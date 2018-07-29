From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Sun, 29 Jul 2018 21:13:36 +0000
Message-ID: <43282.rc205987234@nixpkgs.nixlore.dev>
In-Reply-To: <43282.patch.bd40c92c2c3c@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev> <43282.patch.bd40c92c2c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#discussion_r205987234
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/oh-my-zsh.nix b/nixos/modules/programs/zsh/oh-my-zsh.nix
> @@ -60,23 +68,32 @@ in
>        };
>      };
>  
> -    config = mkIf cfg.enable {
> +    config = with builtins; mkIf cfg.enable (let

`with builtins;` can be removed, `length` and `head` are in `lib`.
