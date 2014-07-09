From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Improvements to handing vim and vim plugins
Date: Wed, 09 Jul 2014 21:23:29 +0000
Message-ID: <3122.c48536112@nixpkgs.nixlore.dev>
In-Reply-To: <3122@nixpkgs.nixlore.dev>
References: <3122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3122#issuecomment-48536112
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, #959 was helpful indeed. It seems that it was agreed that vimrc should be placed in `/etc/vim/vimrc`, but it hasn't been done. Also my mistake that I thought that vim would read both `PREFIX/share/vim/vimrc` and `/etc/vimrc`. It reads single one. So I've added a config to read `/etc/vimrc` or `/etc/vim/vimrc` (the first which exists). 

I've also added `set nocompatible` and `syntax on` by default as its something that everyone wants in 2014. Also it's enabled in both ubuntu and archlinux (I believe debian, and many other distributions too). And upgraded vim to 7.4.335.

Feel free to apply this pull request without removing `wrapVim`, but it must be fixed if left in nixpkgs. (Also at least no need to add wrapVim into all-packages, because it's meaningless without customization of vimrc itself)
