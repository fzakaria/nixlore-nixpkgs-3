From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix zsh completions
Date: Thu, 24 Aug 2017 20:47:51 +0000
Message-ID: <28550.rc135126573@nixpkgs.nixlore.dev>
In-Reply-To: <28550.patch.f0509c244276@nixpkgs.nixlore.dev>
References: <28550@nixpkgs.nixlore.dev> <28550.patch.f0509c244276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28550#discussion_r135126573
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
> @@ -156,6 +156,11 @@ in
> [...]
> +        # Tell zsh how to find installed completions
> +        for p in ''${(z)NIX_PROFILES}; do
> +          fpath+=($p/share/zsh/site-functions $p/share/zsh/$ZSH_VERSION/functions $p/share/zsh/vendor-completions)
> +        done
> +
>          HELPDIR="${pkgs.zsh}/share/zsh/$ZSH_VERSION/help"
>  
>          ${optionalString cfg.enableCompletion "autoload -U compinit && compinit"}

It might be better to move this after `cfg.interactiveShellInit` that way extending fpath in there also works as expected.
