From: "pkral78" <pkral78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Sun, 29 Dec 2019 13:11:04 +0000
Message-ID: <38535.rc361849337@nixpkgs.nixlore.dev>
In-Reply-To: <38535.rc179910220@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev> <38535.rc179910220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#discussion_r361849337
X-GitHub-Login: pkral78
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

Note that disabling `zsh` on global system level and leave it enabled only at home manager user level, eliminate this weird (IMHO very uncommon) option.
