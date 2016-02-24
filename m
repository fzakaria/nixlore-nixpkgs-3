From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ranger: can't open tar files (less -R: command not found)
Date: Wed, 24 Feb 2016 23:59:03 +0000
Message-ID: <13436.c188526151@nixpkgs.nixlore.dev>
In-Reply-To: <13436@nixpkgs.nixlore.dev>
References: <13436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13436#issuecomment-188526151
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using zsh?
It seems zsh fails to execute a command with flags in an environment variable.

bash:

```
$ $PAGER test.txt
-> working
```

zsh:

```
$ $PAGER test.txt
less -R: command not found

$ PAGER="less"; $PAGER test.txt
-> working
```

And it happens with other commands too:

```
$ LS="ls"; $LS
-> working

$ MYLS="ls -lisha"; $MYLS
ls -lisha: command not found
```
