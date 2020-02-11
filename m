From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weechat-matrix: no module named Logbook
Date: Tue, 11 Feb 2020 08:58:39 +0000
Message-ID: <79646.c584533081@nixpkgs.nixlore.dev>
In-Reply-To: <79646@nixpkgs.nixlore.dev>
References: <79646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79646#issuecomment-584533081
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint, @emilazy. I tried with the expression you gave, and got this:
```
 python: stdout/stderr (?): Traceback (most recent call last):
 python: stdout/stderr (?):   File "/nix/store/b7ijkimgsqwgc9x6n0ccvxna1g5yrvj0-python3.7-weechat-matrix-unstable-2020-01-21/share/matrix.py", line
 55, in <module>
 python: stdout/stderr (?):     from matrix import globals as G
 python: stdout/stderr (?): ModuleNotFoundError: No module named 'matrix'
 python: unable to parse file "/nix/store/b7ijkimgsqwgc9x6n0ccvxna1g5yrvj0-python3.7-weechat-matrix-unstable-2020-01-21/share/matrix.py"
```
Looks like it can't find the module that's in the weechat-matrix site-packages itself. It does work with this monstrosity:

> (availablePlugins.python.withPackages (_: weechat-matrix.propagatedBuildInputs ++ [ weechat-matrix ]))

But boy, that's a pretty rough packaging story :|
