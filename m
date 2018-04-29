From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable: unable to use plugin syntax files
Date: Sun, 29 Apr 2018 17:39:36 +0000
Message-ID: <39364.c385268021@nixpkgs.nixlore.dev>
In-Reply-To: <39364@nixpkgs.nixlore.dev>
References: <39364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39364#issuecomment-385268021
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a way to work around this. I added a symlink to the relevant syntax file in my user vim config:
```sh
ln -s \
    /run/current-system/sw/share/vim-plugins/haskell-vim/syntax/haskell.vim \
    ~/.vim/syntax/haskell.vim
```
This works because `~/.vim` is earlier in Vims runtimepath than $VIMRUNTIME is.

I was mystified for a while as to why `/run/current-system/sw/share/vim-plugins/` was empty despite all the plugins I've baked into my Vim derivation, but finally realized they only show up there if they're listed in `environment.systemPackages`. I previously had no need to include them in that list. Now, I've added the haskell-vim plugin to `systemPackages` and everything works.
