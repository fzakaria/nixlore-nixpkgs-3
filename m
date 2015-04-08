From: "imz" <imz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: escape sequences displayed verbatim in man ("xterm" terminfo is used)
Date: Wed, 08 Apr 2015 14:56:34 +0000
Message-ID: <7269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7269
X-GitHub-Login: imz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've installed `man`. (I'm using nix as a single user under CentOS.)

I'm running `man` in a terminal (`TERM` is set to `xterm`) in an ssh session.

The version from nix:
```
$ man man
```
displays verbatim the escape sequences, like this:
```
man(1)                                                                                         General Commands Manual                                                                                         man(1)

ESC[1mNAMEESC[0m
       man - format and display the on-line manual pages

ESC[1mSYNOPSISESC[0m
```
whereas the version from CentOS:
```
$ /usr/bin/man man
```
renders everything smoothly.
## Some exploration (regarding terminfo)

The first thing I wanted to check was which terminfo file is used:
```
$ strace -fF -e trace=file /usr/bin/man man 2> man_sys.trace
$ strace -fF -e trace=file man man 2> man_nix.trace
$ fgrep xterm *.trace
man_nix.trace:[pid 123578] access("/nix/store/g5wsmk977z2hmqwb0a2pvlyr3wx2w1bg-ncurses-5.9/share/terminfo/x/xterm", R_OK <unfinished ...>
man_nix.trace:[pid 123578] open("/nix/store/g5wsmk977z2hmqwb0a2pvlyr3wx2w1bg-ncurses-5.9/share/terminfo/x/xterm", O_RDONLY) = 4
man_sys.trace:[pid 124991] access("/etc/terminfo/x/xterm", R_OK) = -1 ENOENT (No such file or directory)
man_sys.trace:[pid 124991] access("/usr/share/terminfo/x/xterm", R_OK <unfinished ...>
man_sys.trace:[pid 124991] open("/usr/share/terminfo/x/xterm", O_RDONLY) = 4
$ 
```
So, both commands do use a terminfo file. Well, they differ, but
I'm not sure that this is the problem:
```
$ diff /nix/store/g5wsmk977z2hmqwb0a2pvlyr3wx2w1bg-ncurses-5.9/share/terminfo/x/xterm /usr/share/terminfo/x/xterm
Binary files /nix/store/g5wsmk977z2hmqwb0a2pvlyr3wx2w1bg-ncurses-5.9/share/terminfo/x/xterm and /usr/share/terminfo/x/xterm differ
$ 
```
The version in CentOS:
```
$ rpm -qf /usr/share/terminfo/x/xterm
ncurses-base-5.7-3.20090208.el6.x86_64
$ 
```
## Any ideas?

Should something be fixed in nixpkgs, and what?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7269
