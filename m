From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Sat, 07 Apr 2018 06:46:36 +0000
Message-ID: <38535.rc179910220@nixpkgs.nixlore.dev>
In-Reply-To: <38535.patch.5e32cdb90445@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev> <38535.patch.5e32cdb90445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#discussion_r179910220
X-GitHub-Login: Mic92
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

I know other distros do not that anything, but they also do not have configuration management that let user's override.
The default prompt of zsh is almost useless. Could we at least have something that is consistent with our bash prompt?

```
          # Provide a nice prompt if the terminal supports it.
          if [ "$TERM" != "dumb" -o -n "$INSIDE_EMACS" ]; then
            PROMPT_COLOR="1;31m"
            let $UID && PROMPT_COLOR="1;32m"
            PS1="\n\[\033[$PROMPT_COLOR\][\u@\h:\w]\\$\[\033[0m\] "
            if test "$TERM" = "xterm"; then
              PS1="\[\033]2;\h:\u:\w\007\]$PS1"
            fi
          fi
```

it does not have to be fancy pants, but it should be a bit saner to what zsh provide by default.
The reason is, that in automatically configured systems, you don't want to spend time on setting up dotfiles.
Also when users configure their shells the first time they also should not suffer from eye bleeding.
