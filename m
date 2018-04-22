From: "giraffito" <giraffito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Sun, 22 Apr 2018 20:07:24 +0000
Message-ID: <38535.rc183249421@nixpkgs.nixlore.dev>
In-Reply-To: <38535.rc179910220@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev> <38535.rc179910220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#discussion_r183249421
X-GitHub-Login: giraffito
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

I'm not enough of a zsh expert to know how to write an idiomatic configuration, but I would like to avoid having a prompt theme injected by default since this changes the effect of dotfiles atop a regular install compared to other distros.

To me, it seems like automated deploys using zsh will also have custom configuration for it, since zsh is not a default shell in the first place (opinionated sysadmins tend to come with their own dotfiles :P).

Unless someone knows of a way to make the default zsh configuration friendly which will *not* interfere with other nixos-provided zsh configuration nor user dotfiles, I think we should merge this as-is. Users are used to adding their own config, but shouldn't have to contend with unexpected pre-existing configuration that isn't familiar from other distros or zsh experience.
