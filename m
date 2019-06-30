From: "rwanyoike" <rwanyoike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell dictionary
Date: Sun, 30 Jun 2019 17:59:00 +0000
Message-ID: <1000.c507055128@nixpkgs.nixlore.dev>
In-Reply-To: <1000@nixpkgs.nixlore.dev>
References: <1000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1000#issuecomment-507055128
X-GitHub-Login: rwanyoike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aspell config file is `~/.aspell.conf` not `.aspell-conf`:
```
$ < ~/.aspell.conf
data-dir /Users/rwanyoike/.nix-profile/lib/aspell
```
An environment variable can also work:
```
ASPELL_CONF="data-dir ${HOME}/.nix-profile/lib/aspell"
```
You can confirm with `aspell dump config`:
```
$ aspell dump config | grep data-dir                                                                                                                                  # data-dir (string)
data-dir /Users/rwanyoike/.nix-profile/lib/aspell
# default: <data-dir> = /Users/rwanyoike/.nix-profile/lib/aspell
# local-data-dir (string)
```
