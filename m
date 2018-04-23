From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Mon, 23 Apr 2018 19:43:06 +0000
Message-ID: <38535.rc183514671@nixpkgs.nixlore.dev>
In-Reply-To: <38535.rc179910220@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev> <38535.rc179910220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#discussion_r183514671
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
> @@ -69,7 +69,7 @@ in
>  
>        promptInit = mkOption {
>          default = ''
> -          autoload -U promptinit && promptinit && prompt walters
> +          autoload -U promptinit && promptinit

Anything that runs afterwards, including traditional dotfiles like `~/.zshrc` will override the system defaults. Alternatively it can be disabled globally with `programs.zsh.promptInit = mkForce "";`, the option should probably be `types.str` instead of `types.lines` then regular assignment would just work.
