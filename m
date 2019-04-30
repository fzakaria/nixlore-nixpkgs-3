From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansifilter: 2.13 -> 2.14
Date: Tue, 30 Apr 2019 04:39:19 +0000
Message-ID: <60454.c487819263@nixpkgs.nixlore.dev>
In-Reply-To: <60454@nixpkgs.nixlore.dev>
References: <60454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60454#issuecomment-487819263
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine with:
```
nix build '(with import (builtins.fetchTarball { url = "https://github.com/r-ryantm/nixpkgs/archive/auto-update/ansifilter.tar.gz"; }) {}; pkgs.ansifilter)'
```

And seems to work:

```
$ echo -e '\e[32mcome on and \e[1;31mslam' | ./result/bin/ansifilter --bbcode
[color=#00cd00]come on and [/color][color=#ff0000][b]slam
[/b][/color]
```
