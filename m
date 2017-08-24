From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make zshrc more predictable
Date: Thu, 24 Aug 2017 20:44:46 +0000
Message-ID: <25648.rc135125845@nixpkgs.nixlore.dev>
In-Reply-To: <25648.rc117305757@nixpkgs.nixlore.dev>
References: <25648@nixpkgs.nixlore.dev> <25648.rc117305757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25648#discussion_r135125845
X-GitHub-Login: olejorgenb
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

@yacinehmito Are you 100% sure about that?

http://zsh.sourceforge.net/Doc/Release/Completion-System.html#Autoloaded-files

> When **compinit** is run, it searches all such files accessible via fpath/FPATH and reads the first line of each of them. This line should contain one of the tags described below. Files whose first line does not start with one of these tags are not considered to be part of the completion system and will not be treated specially.
