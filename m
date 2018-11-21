From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Wed, 21 Nov 2018 11:48:31 +0000
Message-ID: <45950.c440636018@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-440636018
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`grilo` upgrade seems to break things, eg. [`grilo-plugins`](https://hydra.nixos.org/build/84536082/nixlog/1):
```
../src/flickr/grl-flickr.c:31:10: fatal error: grilo.h: No such file or directory
 #include <grilo.h>
          ^~~~~~~~~
```
[`enchant`](https://hydra.nixos.org/build/84520323/log) is also breaking due to `hunspell` upgrade (unrelated to our PR though), adding `ncurses` to buildinputs fixes it, but that shouldn't really be necessary:
```
/nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/ld: cannot find -ltinfo
collect2: error: ld returned 1 exit status
```
