From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Integrated terminal running zsh crash Visual Studio Code
Date: Tue, 23 Jul 2019 14:42:27 +0000
Message-ID: <65261.c514240741@nixpkgs.nixlore.dev>
In-Reply-To: <65261@nixpkgs.nixlore.dev>
References: <65261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65261#issuecomment-514240741
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That did the trick.I have
```
DEFAULT_USER=paki
### Added by Zplugin's installer
source '/home/paki/.zplugin/bin/zplugin.zsh'
autoload -Uz _zplugin
(( ${+_comps} )) && _comps[zplugin]=_zplugin
### End of Zplugin's installer chunk

# module_path+=( "/home/pasquale/.zplugin/bin/zmodules/Src" )



setopt promptsubst
zplugin ice wait"0" lucid
zplugin snippet OMZ::lib/git.zsh
plugins=(
  git command-not-found common-aliases compleat debian
  dircycle django extract git-extras perl
  pip python pylint sudo systemd colored-man-pages vscode
  man mercurial
)
for i in $plugins
{
  zplugin ice wait"0" lucid
  zplugin snippet OMZ::plugins/$i/$i.plugin.zsh
}
zplugin light  "zdharma/zconvey"
github=(
  "mollifier/cd-gitroot"
  "gmatheu/zsh-plugins"
  "MichaelAquilina/zsh-you-should-use"
  "Valodim/zsh-_url-httplink"
  "zdharma/fast-syntax-highlighting"
  #"aperezdc/zsh-fzy"
  "Tarrasch/zsh-bd"
  "AlexGascon/pipenv-oh-my-zsh"
  "joepvd/zsh-hints"
  "psprint/ztrace"
  "aramboi/zsh-ipfs"
  "zpm-zsh/ssh"
  "joow/youtube-dl"
  "zsh-users/zsh-history-substring-search"
  #"psprint/zsh-editing-workbench"
)
for i in $github
{
  zplugin ice wait"0" lucid
  zplugin light $i
}

source ~/.zplugin/plugins/zsh-users---zsh-history-substring-search/zsh-history-substring-search.zsh
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

POWERLEVEL9K_LEFT_PROMPT_ELEMENTS=(context dir dir_writable vcs virtualenv root_indicator)
POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS=(command_execution_time status background_jobs todo  )
zplugin load romkatv/powerlevel10k
```
