From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: enable configure history and custom options
Date: Mon, 18 Mar 2019 17:48:35 +0000
Message-ID: <57856.rc266565806@nixpkgs.nixlore.dev>
In-Reply-To: <57856.rc266561073@nixpkgs.nixlore.dev>
References: <57856@nixpkgs.nixlore.dev> <57856.rc266561073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57856#discussion_r266565806
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
> @@ -162,12 +189,11 @@ in
> [...]
>          . /etc/zinputrc
>  
> -        # history defaults
> -        SAVEHIST=2000
> -        HISTSIZE=2000
> -        HISTFILE=$HOME/.zsh_history
> +        export SAVEHIST=${toString cfg.histSize}
> +        export HISTSIZE=${toString cfg.histSize}

I don't know how zsh behaves in this case. Zsh has the HIST_EXPIRE_DUPS_FIRST option, which removes duplicates when limit is exceeded. I normally put HISTSIZE=1000000 and HISTFILESIZE=$HISTSIZE in interactiveShellInit, and it was always enough
