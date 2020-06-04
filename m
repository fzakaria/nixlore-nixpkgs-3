From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses recursive symlink
Date: Thu, 04 Jun 2020 15:15:56 +0000
Message-ID: <34472.c638917189@nixpkgs.nixlore.dev>
In-Reply-To: <34472@nixpkgs.nixlore.dev>
References: <34472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34472#issuecomment-638917189
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand the origin issue was that nix-env wasn't able to properly combine the include symlinks for multiple ncurses

```
$ ls -l /nix/store/*ncurses*-dev/include 
/nix/store/wa4p4xm8b6m3hdypp7z2mwwcqk6a2f58-ncurses-6.1-20190112-dev/include:
...
lrwxrwxrwx 1 root root     1 Dec 31  1969 ncurses -> .
lrwxrwxrwx 1 root root     8 Dec 31  1969 ncurses.h -> curses.h
lrwxrwxrwx 1 root root     1 Dec 31  1969 ncursesw -> .
```

and a solution was to instead (of symlinking _ncurses_ and _ncursesw_ to _._) make _ncurses_ and _ncursesw_ directories that contained symlinks back to all the individual header files (as is done in fedora and such).

As per mboisson's comment, it seems this was fixed in 17.09 though, so I think we might as well close it as 16.09 is truly old now.
