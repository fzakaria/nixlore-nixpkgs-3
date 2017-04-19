From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh option 'interactiveShellInit' not respecting set value
Date: Wed, 19 Apr 2017 07:55:53 +0000
Message-ID: <24963.c295148557@nixpkgs.nixlore.dev>
In-Reply-To: <24963@nixpkgs.nixlore.dev>
References: <24963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24963#issuecomment-295148557
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

{ config, pkgs, ... }:

{
  ##  ZSH Configuration  ##
  programs.zsh.interactiveShellInit = ''
    COMPUTER="atom";
    ZSH=${pkgs.oh-my-zsh}/share/oh-my-zsh/                    # OMZ install
    HISTFILE=$HOME/Computer/Profiles/oh-my-zsh/zsh_history
    ZSH_CUSTOM=$HOME/Computer/Profiles/oh-my-zsh/custom       # OMZ directory
    ZSH_THEME="af-magic"
    DISABLE_AUTO_UPDATE=true
    plugins=(git systemd ruby gem history sudo node npm nvm zsh-autosuggestions )
    source $ZSH/oh-my-zsh.sh
    ## -------- MISC -------- ##
    export XDG_CONFIG_HOME=$HOME/.config
    export ELECTRON_TRASH=kioclient5
    export EDITOR="nano"
    export XENVIRONMENT=$HOME/.Xdefaults
  '';

  programs.zsh.promptInit = "";
}

```
