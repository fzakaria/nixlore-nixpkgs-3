From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea 1.10.3 -> 1.11.0
Date: Sat, 14 Mar 2020 15:54:04 +0000
Message-ID: <80175.c599084952@nixpkgs.nixlore.dev>
In-Reply-To: <80175@nixpkgs.nixlore.dev>
References: <80175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80175#issuecomment-599084952
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we touched by this issue?

We probably are, unfortunately I wasn't able to test that because starting the result binary failed with
```
2020/03/14 16:52:08 routers/init.go:71:GlobalInit() [F] Git module init failed: Failed to execute 'git config --global core.quotepath false': error: could not lock config file $HOME/.config/git/config: Read-only file system
```
where the error in itself makes sense as my git config is managed through home-manager, but I guess I'm doing it wrong? I was just trying to run `./result-bin/bin/gitea`
