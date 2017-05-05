From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-git-prompt: Init at 0.5
Date: Fri, 05 May 2017 05:58:25 +0000
Message-ID: <25515.rc114935504@nixpkgs.nixlore.dev>
In-Reply-To: <25515.patch.7c185d4af921@nixpkgs.nixlore.dev>
References: <25515@nixpkgs.nixlore.dev> <25515.patch.7c185d4af921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25515#discussion_r114935504
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh-git-prompt/default.nix b/pkgs/shells/zsh-git-prompt/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +#
> +# Usage: source the zshrc.sh from your own .zshrc, like one of these:
> +#
> +#   source /run/current-system/sw/share/zsh-git-prompt/zshrc.sh
> +# or
> +#   source ~/.nix-profile/share/zsh-git-prompt/zshrc.sh
> +# or
> +#   source /nix/store/HASH-zsh-git-prompt-VER/share/zsh-git-prompt/zshrc.sh

I would also mention here:

```nix
{ #/etc/nixos/configuration.nix
programs.zsh.interactiveShellInit = ''
  source ${pkgs.zsh-git-prompt}/share/zsh-git-prompt/zshrc.sh
'';
}
```
