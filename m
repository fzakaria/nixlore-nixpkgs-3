From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust2jaqt: make it work again
Date: Sun, 01 Mar 2020 11:34:07 +0000
Message-ID: <81301.c593086857@nixpkgs.nixlore.dev>
In-Reply-To: <81301@nixpkgs.nixlore.dev>
References: <81301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81301#issuecomment-593086857
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing random review.

For me, this package's binaries don't work at all, in all versions that I checked (`release-19.09`, `master`, and this PR). Here is what I see in all cases:

```
> faust2jaqt
which: no qmake-qt5 in (... a long list of directories ...)
which: no qmake-qt4 in (... a long list of directories ...)
```

However, if I try to run `faust2jaqt` in a pure nix-shell environment, the result is different.

In `release-19.09`:
```
$ faust2jaqt 
/nix/store/ysqw6aqgxc61albr5j3papksnjcdp3hb-faust2jaqt-2.5.23/bin/.faust2jaqt-wrapped: line 39: which: command not found
/nix/store/ysqw6aqgxc61albr5j3papksnjcdp3hb-faust2jaqt-2.5.23/bin/.faust2jaqt-wrapped: line 39: which: command not found
```

In `master`:
```
$ faust2jaqt 
sh: which: command not found
sh: which: command not found
sh: which: command not found
/nix/store/i8v9bask59xs22sfgv882414lc6psyyd-faust2jaqt-2.20.2/bin/.faust2jaqt-wrapped: line 29: which: command not found
/nix/store/i8v9bask59xs22sfgv882414lc6psyyd-faust2jaqt-2.20.2/bin/.faust2jaqt-wrapped: line 29: which: command not found
```

With this PR:
```
$ faust2jaqt
which: no qmake-qt5 in (... a long list of directories ...)
which: no qmake-qt4 in (... a long list of directories ...)
```
