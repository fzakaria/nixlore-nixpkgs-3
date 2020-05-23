From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oh-my-zsh prompt error
Date: Sat, 23 May 2020 14:46:47 +0000
Message-ID: <88088.c633068510@nixpkgs.nixlore.dev>
In-Reply-To: <88088@nixpkgs.nixlore.dev>
References: <88088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88088#issuecomment-633068510
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus It looks like my `.zshrc` is managed by `home-manager`:

```
    zsh = {
      enable = true;
      enableCompletion = true;
    };
```
It generates this file:
```
typeset -U path cdpath fpath manpath

for profile in ${(z)NIX_PROFILES}; do
  fpath+=($profile/share/zsh/site-functions $profile/share/zsh/$ZSH_VERSION/functions $profile/share/zsh/vendor-completions)
done

HELPDIR="/nix/store/a6lrf0glzangr2zssydys99ad2s6fbzq-zsh-5.8/share/zsh/$ZSH_VERSION/help"









# Oh-My-Zsh calls compinit during initialization,
# calling it twice causes sight start up slowdown
# as all $fpath entries will be traversed again.
autoload -U compinit && compinit



# Environment variables
. "/nix/store/ik4zkfwlma5z46ywbr1yn9nz2v9f5hb6-home-manager-path/etc/profile.d/hm-session-vars.sh"






# History options should be set in .zshrc and after oh-my-zsh sourcing.
# See https://github.com/rycee/home-manager/issues/177.
HISTSIZE="10000"
SAVEHIST="10000"
HISTFILE="$HOME/.zsh_history"
mkdir -p "$(dirname "$HISTFILE")"

setopt HIST_FCNTL_LOCK
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
unsetopt HIST_EXPIRE_DUPS_FIRST
setopt SHARE_HISTORY
unsetopt EXTENDED_HISTORY


GPG_TTY="$(tty)"
export GPG_TTY


# Aliases
```
