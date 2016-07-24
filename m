From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something between 125ffff..d458029 broke xterm
Date: Sun, 24 Jul 2016 17:12:45 +0000
Message-ID: <17170.c234789330@nixpkgs.nixlore.dev>
In-Reply-To: <17170@nixpkgs.nixlore.dev>
References: <17170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17170#issuecomment-234789330
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did `strace nvim /tmp/mutt-... 2> /tmp/strace.out`. I got a 2mb strace output file, ending with these lines:
```
write(22, "\1\0\0\0\0\0\0\0", 8)        = 8
futex(0x7fb73ddfee40, FUTEX_WAKE_PRIVATE, 1) = 1
write(22, "\1\0\0\0\0\0\0\0", 8)        = 8
epoll_wait(10, [], 1024, 0)             = 0
epoll_wait(10, [], 1024, 0)             = 0
epoll_wait(10, strace: Process 22781 detached
 <detached ...>
Vim: Caught deadly signal 'SIGHUP'

Vim: Finished.
```
With no vimrc:
```
$ strace nvim -u NORC /tmp/mutt-... 2> /tmp/norc-strace.out
```
everything works.
