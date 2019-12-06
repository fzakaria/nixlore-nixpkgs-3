From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: use hiPrio (fix #71300)
Date: Fri, 06 Dec 2019 15:39:43 +0000
Message-ID: <74358.c562622162@nixpkgs.nixlore.dev>
In-Reply-To: <74358@nixpkgs.nixlore.dev>
References: <74358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74358#issuecomment-562622162
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed, it only merges in the terminfo variants that are not in ncurses.
```
$ ls -la /run/current-system/sw/share/terminfo/a/alacritty*
lrwxrwxrwx 91 root  1 Jan  1970  /run/current-system/sw/share/terminfo/a/alacritty -> /nix/store/yfpiz0n3dykir9r2skbxlvcard9xp275-ncurses-6.1-20190112/share/terminfo/a/alacritty
lrwxrwxrwx 98 root  1 Jan  1970  /run/current-system/sw/share/terminfo/a/alacritty+common -> /nix/store/yfpiz0n3dykir9r2skbxlvcard9xp275-ncurses-6.1-20190112/share/terminfo/a/alacritty+common
lrwxrwxrwx 98 root  1 Jan  1970  /run/current-system/sw/share/terminfo/a/alacritty-direct -> /nix/store/yfpiz0n3dykir9r2skbxlvcard9xp275-ncurses-6.1-20190112/share/terminfo/a/alacritty-direct
```
Right now I switched to TERM=alacritty-direct in `~/.config/alacritty/alacritty.yml`:
```
env:
#  # TERM variable
#  #
#  # This value is used to set the `$TERM` environment variable for
#  # each instance of Alacritty. If it is not present, alacritty will
#  # check the local terminfo database and use 'alacritty' if it is
#  # available, otherwise 'xterm-256color' is used.
#  TERM: xterm-256color
   TERM: alacritty-direct
```
**Update** mhm both `alacritty-direct` and `alacritty` no longer seem to work with OSC52 and tmux, what a shame. Could be unrelated so. They changed something there `Escape for reading clipboard (OSC 52 ; <s / p / c> ; ? BEL)` in alacritty 0.4.

**UPDATE2** This bug seems to be fixed in https://github.com/jwilm/alacritty/pull/2966

**UPDATE 3** This alacritty version no longer has the bug: https://github.com/Mic92/nixpkgs/commit/2dcc8847c76758b2f6c601e013666bbb04b98c59
