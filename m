From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchShebangs: rewrite ".../bin/env python" to /nix/store/.../python
Date: Fri, 03 Jan 2014 12:52:42 +0000
Message-ID: <1302.c31520651@nixpkgs.nixlore.dev>
In-Reply-To: <1302@nixpkgs.nixlore.dev>
References: <1302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1302#issuecomment-31520651
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started my Ubuntu VM and this is the start of `guile-config` (unpatched I presume):
```
#!/usr/bin/guile-1.8 \
-e main -s
!#
;;;; guile-config --- utility for linking programs with Guile
;;;; Jim Blandy <jim@red-bean.com> --- September 1997
;;;;
```
Removing the '\' breaks the program, so patchShebangs must not do that.

Ah, `read -r` seems to be what's needed here (-r: do not allow backslashes to escape any characters).
```
$ read oldPath arg0 args <<< 'shebang \'; echo $?
1
$ read -r oldPath arg0 args <<< 'shebang \'; echo $?
0
$ echo $oldPath
shebang
$ echo $arg0
\
$ echo $args

```
