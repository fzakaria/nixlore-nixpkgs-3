From: "fishyfriend" <fishyfriend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: urxvtd service doesn't work first time
Date: Sun, 25 Nov 2018 20:37:39 +0000
Message-ID: <23193.c441471035@nixpkgs.nixlore.dev>
In-Reply-To: <23193@nixpkgs.nixlore.dev>
References: <23193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23193#issuecomment-441471035
X-GitHub-Login: fishyfriend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at this on NixOS 18.09 under XMonad. I think the issue is that urxvtd is not compatible with socket activation. When urxvtd starts, instead of listening on the socket provided by systemd, it creates its own fresh socket file at the same path (`$RXVT_SOCKET`), replacing the old one. So when you start urxvtc the first time, it hangs because it's connecting to systemd's original socket whereas urxvtd has created and bound to a different one. When you start urxvtc a second time, the issue does not occur since urxvtd is already running (urxvtd creates a new socket only once, when it starts up).

To verify I used these shell commands:

    systemctl --user stop urxvtd.service urxvtd.socket
    systemctl --user start urxvtd.socket
    ps -ef | grep urxvtd               # urxvtd is not running
    stat --format %i "$RXVT_SOCKET"    # prints the inode of the socket file
    urxvtc                             # hangs, kill it with Ctrl-C
    ps -ef | grep urxvtd               # now urxvtd has started
    stat --format %i "$RXVT_SOCKET"    # socket inode has changed
    urxvtc                             # works as normal
    stat --format %i "$RXVT_SOCKET"    # socket inode has not changed

Checking [rxvt-unicode source code][1] confirms that it intends to delete the existing file at `$RXVT_SOCKET`.

[1]: https://github.com/exg/rxvt-unicode/blob/rxvt-unicode-rel-9.22/src/rxvtd.C#L105
