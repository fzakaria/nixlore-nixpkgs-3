From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminfo: symlink terminfo to /etc for ncurses
Date: Fri, 21 Jul 2017 18:37:09 +0000
Message-ID: <26897.c317079907@nixpkgs.nixlore.dev>
In-Reply-To: <26897@nixpkgs.nixlore.dev>
References: <26897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26897#issuecomment-317079907
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't actually clear to me why we need to set $TERMINFO_DIRS at all. Ncurses looks in its own $out/share/terminfo by default, so it seems to me that it can find terminfo files just fine without $TERMINFO_DIRS or /etc/terminfo.

Theoretically, $TERMINFO_DIRS allows people to install additional terminfo files in their own profile or in the system profile, but anybody still need that in 2017?

Regarding #19785 the real question is why zsh doesn't use $ncurses/share/terminfo. A quick strace shows zsh finding terminfo files just fine when $TERMINFO_DIRS is unset:
```
$ strace ./result/bin/zsh 2>&1 | grep terminfo
stat("/home/eelco/.terminfo", 0x21bc1c0) = -1 ENOENT (No such file or directory)
stat("/nix/store/hq2knvazvxrkf3gy49r5v51r8xq1i6qh-ncurses-6.0/share/terminfo", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
access("/nix/store/hq2knvazvxrkf3gy49r5v51r8xq1i6qh-ncurses-6.0/share/terminfo/x/xterm-256color", R_OK) = 0
open("/nix/store/hq2knvazvxrkf3gy49r5v51r8xq1i6qh-ncurses-6.0/share/terminfo/x/xterm-256color", O_RDONLY) = 11
% 
```
