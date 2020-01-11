From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.discordpy: 1.2.4 -> 1.2.5, enable, add import checks
Date: Sat, 11 Jan 2020 20:41:01 +0000
Message-ID: <77465.c573352634@nixpkgs.nixlore.dev>
In-Reply-To: <77465@nixpkgs.nixlore.dev>
References: <77465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77465#issuecomment-573352634
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not really sure about the setup, but importing works:

```
[2 built (1 failed), 2 copied (0.8 MiB), 0.2 MiB DL]
error: build of '/nix/store/r1zpj6mi1g5ybalnrh30kmfrmiagbdmb-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77465
1 package failed to build:
python38Packages.discordpy

1 package built:
python37Packages.discordpy

[0.0 MiB DL]
error: build log of '/nix/store/mvql2m09sii1fiyk1mn9c0ljvw7bxvwf-python3.8-discord.py-1.2.5.drv' is not available
$ nix-shell /home/jon/.cache/nixpkgs-review/pr-77465/shell.nix

[nix-shell:/home/jon/.cache/nixpkgs-review/pr-77465]$ python
Python 3.7.6 (default, Dec 18 2019, 19:23:55)
[GCC 9.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import discord
>>>
```
