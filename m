From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make zshrc more predictable
Date: Thu, 18 May 2017 19:53:21 +0000
Message-ID: <25648.rc117338336@nixpkgs.nixlore.dev>
In-Reply-To: <25648.rc117304417@nixpkgs.nixlore.dev>
References: <25648@nixpkgs.nixlore.dev> <25648.rc117304417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25648#discussion_r117338336
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
> @@ -182,8 +147,36 @@ in
> [...]
> +
> +        ${zshAliases}
> +
> +        autoload -U promptinit && promptinit && prompt walters
> +
> +        ${cfge.interactiveShellInit}
> +
> +        HELPDIR="${pkgs.zsh}/share/zsh/$ZSH_VERSION/help"

yes, there's probably not a reason to override it but it would be consistent the with other environment variables.
