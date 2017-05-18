From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make zshrc more predictable
Date: Thu, 18 May 2017 17:22:42 +0000
Message-ID: <25648.rc117305757@nixpkgs.nixlore.dev>
In-Reply-To: <25648.patch.1f70f3801b71@nixpkgs.nixlore.dev>
References: <25648@nixpkgs.nixlore.dev> <25648.patch.1f70f3801b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25648#discussion_r117305757
X-GitHub-Login: LnL7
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

I think this should be moved to the end, that way if a user extends `fpath` in there the completions will be loaded as expected.
Also `${optionalString cfg.enableCompletion "autoload -U compinit && compinit"}` is a little bit nicer.
