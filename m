From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make zshrc more predictable
Date: Thu, 18 May 2017 19:32:25 +0000
Message-ID: <25648.rc117334156@nixpkgs.nixlore.dev>
In-Reply-To: <25648.rc117304417@nixpkgs.nixlore.dev>
References: <25648@nixpkgs.nixlore.dev> <25648.rc117304417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25648#discussion_r117334156
X-GitHub-Login: yacinehmito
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

Same comment as the previous one; I only copy-pasted. It may be at the end of the file to prevent the user from setting `HELPDIR`. I can move it at the top if you wish so.
