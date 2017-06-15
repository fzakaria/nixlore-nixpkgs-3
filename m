From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make zshrc more predictable
Date: Thu, 15 Jun 2017 15:47:03 +0000
Message-ID: <25648.rc122238714@nixpkgs.nixlore.dev>
In-Reply-To: <25648.rc117305757@nixpkgs.nixlore.dev>
References: <25648@nixpkgs.nixlore.dev> <25648.rc117305757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25648#discussion_r122238714
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
> @@ -97,45 +95,6 @@ in
> [...]
> -        setopt HIST_IGNORE_DUPS SHARE_HISTORY HIST_FCNTL_LOCK
> -
> -        # Tell zsh how to find installed completions
> -        for p in ''${(z)NIX_PROFILES}; do
> -          fpath+=($p/share/zsh/site-functions $p/share/zsh/$ZSH_VERSION/functions)
> -        done
> -
> -        ${if cfg.enableCompletion then "autoload -U compinit && compinit" else ""}

Actually it's the other way around. Auto-loaded may use `compadd` which require completion to be enable. There is no direct relationship between `compinit` and `fpath`. Therefore I will move `compinit`up.
