From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make zshrc more predictable
Date: Thu, 18 May 2017 19:32:23 +0000
Message-ID: <25648.rc117334145@nixpkgs.nixlore.dev>
In-Reply-To: <25648.rc117305757@nixpkgs.nixlore.dev>
References: <25648@nixpkgs.nixlore.dev> <25648.rc117305757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25648#discussion_r117334145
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

I only copy-pasted the content from `interactiveShellInit` to the actual template, but I can change it if you want me to.

On the first remark about `fpath`, I don't understand how the order is relevant. The variable will be extended either way.

On the second remark, sure, I'll do that.
