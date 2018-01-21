From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XDG_DATA_DIRS reinitalized to an incomplete value by zshenv
Date: Sun, 21 Jan 2018 12:01:21 +0000
Message-ID: <33219.c359243153@nixpkgs.nixlore.dev>
In-Reply-To: <33219@nixpkgs.nixlore.dev>
References: <33219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33219#issuecomment-359243153
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a simple demonstration. My default shell is bash, I enabled `programs.zsh` and then I get

```console
$ echo $SHELL
/run/current-system/sw/bin/bash
$ EDITOR=vim zsh -c 'echo $EDITOR'
nano
$ EDITOR=vim bash -c 'echo $EDITOR'
vim
```

I believe a person having zsh as their default shell will get the output "vim" in both cases.
