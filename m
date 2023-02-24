From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cron: locale to en_US.UTF-8 ... failed
Date: Fri, 24 Feb 2023 17:56:47 +0000
Message-ID: <48642.c1444142662@nixpkgs.nixlore.dev>
In-Reply-To: <48642@nixpkgs.nixlore.dev>
References: <48642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48642#issuecomment-1444142662
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause is rather straight-forward: `cron` heavily restricts the environment variables it passes through to the scripts:
```
SHELL=/bin/sh
PWD=/home/jojo
LOGNAME=jojo
HOME=/home/jojo
USER=jojo
SHLVL=0
PATH=/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin
_=/run/current-system/sw/bin/env
```
Clearly this does not work well on NixOS, which heavily relies on environment variables. In particular, these environment variables should probably be passed through (the `cron` process itself has them!)
```
~ $ env|grep LANG\\\|LOC
LANG=de_DE.utf8
LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive
```

A fix probably requires modifying `cron`, a bit like it was done for `PATH` in https://github.com/NixOS/nixpkgs/issues/16518.

Although just adding
```
LANG=de_DE.utf8
LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive
```
to the conjob should work as a work-around.
