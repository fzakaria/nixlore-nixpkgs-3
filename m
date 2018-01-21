From: "tiramiseb" <tiramiseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XDG_DATA_DIRS reinitalized to an incomplete value by zshenv
Date: Sun, 21 Jan 2018 12:10:25 +0000
Message-ID: <33219.c359243728@nixpkgs.nixlore.dev>
In-Reply-To: <33219@nixpkgs.nixlore.dev>
References: <33219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33219#issuecomment-359243728
X-GitHub-Login: tiramiseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please telle me more about "when an graphical login is started the environment is typically set up through bash"? I'm not an expert of this area, so I'm not sure I understand what you are saying.

What is sure is that I have no `__ETC_*_SOURCES` related to Bash in my environment

----

Regarding the zprofile file, indeed it is not loaded when I start a terminal. However, when I start zsh with the `--login` option, this file is correctly loaded but there is no impact on the value of XDG_DATA_DIRS.

-----

I confirm your last assertion (I don't understand the relation with the current issue, but if it can help, I'm happy to help):
```
$ echo $SHELL        
/run/current-system/sw/bin/zsh
$ EDITOR=vim zsh -c 'echo $EDITOR'
vim
$ EDITOR=vim bash -c 'echo $EDITOR'
vim
```
