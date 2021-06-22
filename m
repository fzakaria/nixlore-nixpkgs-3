From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git commands fail on OS X due to Apple's custom SSH config options
Date: Tue, 22 Jun 2021 12:10:04 +0000
Message-ID: <15686.c865928923@nixpkgs.nixlore.dev>
In-Reply-To: <15686@nixpkgs.nixlore.dev>
References: <15686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15686#issuecomment-865928923
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since no one posted a workaround yet, I will add one: you can tell git to use another ssh program via a handful of ways including [`core.sshCommand`](https://git-scm.com/docs/git-config#Documentation/git-config.txt-coresshCommand), [`$GIT_SSH_COMMAND`](https://git-scm.com/docs/git-config#Documentation/git-config.txt-coresshCommand), [`$GIT_SSH`](https://git-scm.com/book/en/v2/Git-Internals-Environment-Variables#_miscellaneous).

Here is a example of using `core.sshCommand` (probably the one most people need):

```gitconfig
[core]
    sshCommand = /usr/bin/ssh
```
