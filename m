From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jgmenu: 1.1 -> 3.0
Date: Sat, 08 Jun 2019 12:12:02 +0000
Message-ID: <62821.c500119510@nixpkgs.nixlore.dev>
In-Reply-To: <62821@nixpkgs.nixlore.dev>
References: <62821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62821#issuecomment-500119510
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `./result/bin/jgmenu_run` fails for me with `./result/bin/jgmenu_run: line 73: exec: jgmenu: not found`.
> 
> It expects to find `jgmenu` in `PATH`. It should work when the package is installed.

The shell script `jgmenu_run` originally already changes the `PATH` environment variable to include `$out/lib/jgmenu`. I am fixing this issue by also adding `$out/bin` to it.
