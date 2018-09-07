From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Fri, 07 Sep 2018 11:38:38 +0000
Message-ID: <45950.c419413237@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-419413237
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed working spidermonkey to https://github.com/hedning/nixpkgs/commits/gnome-3.30

`gjs` fails due some path weirdness where it tries to link to a file starting with `.//nix/store`:
```
config.status: linking /nix/store/gjxbz4mbyd67vfia9gljwwiiyj6lm4na-gobject-introspection-1.58.0-dev/share/gobject-introspection-1.0/tests/gitestmacros.h to installed-tests/gitestmacros.h
config.status: linking /nix/store/gjxbz4mbyd67vfia9gljwwiiyj6lm4na-gobject-introspection-1.58.0-dev/share/gobject-introspection-1.0/tests/regress.c to installed-tests/regress.c
config.status: linking /nix/store/gjxbz4mbyd67vfia9gljwwiiyj6lm4na-gobject-introspection-1.58.0-dev/share/gobject-introspection-1.0/tests/regress.h to installed-tests/regress.h
config.status: linking .//nix/store/gjxbz4mbyd67vfia9gljwwiiyj6lm4na-gobject-introspection-1.58.0-dev/share/gobject-introspection-1.0/tests/warnlib.c to installed-tests/warnlib.c
config.status: error: .//nix/store/gjxbz4mbyd67vfia9gljwwiiyj6lm4na-gobject-introspection-1.58.0-dev/share/gobject-introspection-1.0/tests/warnlib.c: file not found
```
